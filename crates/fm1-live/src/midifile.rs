//! Standard MIDI file playback into the same emulated MIDI input as a live controller.
use std::{path::Path, sync::{Arc, atomic::{AtomicBool, Ordering}, mpsc}, thread, time::{Duration, Instant}};
use fm1_soc::Action;
use midly::{Format, MetaMessage, Smf, Timing, TrackEventKind, live::LiveEvent};

const MAX_BYTES: u64 = 32 * 1024 * 1024;
const MAX_EVENTS: usize = 500_000;

#[derive(Clone, Debug, PartialEq)]
struct Event { at: Duration, bytes: Vec<u8> }

#[derive(Clone, Copy, Debug, PartialEq)]
pub enum Routing { Original, All(u8), AutoStock, AutoFour }

fn read_file(path: &Path) -> Result<Vec<u8>, String> {
    let size = std::fs::metadata(path).map_err(|e| format!("Could not open the MIDI file: {e}"))?.len();
    if size > MAX_BYTES { return Err("The MIDI file is larger than 32 MB.".into()); }
    std::fs::read(path).map_err(|e| format!("Could not read the MIDI file: {e}"))
}

fn note_counts(smf: &Smf<'_>) -> [usize; 16] {
    let mut counts = [0usize; 16];
    for event in smf.tracks.iter().flatten() {
        if let TrackEventKind::Midi { channel, message: midly::MidiMessage::NoteOn { vel, .. } } = event.kind {
            if vel.as_int() > 0 { counts[channel.as_int() as usize] = counts[channel.as_int() as usize].saturating_add(1); }
        }
    }
    counts
}

/// A conservative, explainable mapping. Channels outside the plan carry no notes and are omitted.
fn plan(route: Routing, counts: &[usize; 16]) -> [Option<u8>; 16] {
    let mut map = [None; 16];
    match route {
        Routing::Original => { for (i, dest) in map.iter_mut().enumerate() { *dest = Some(i as u8); } }
        Routing::All(ch) => map.fill(Some(ch)),
        Routing::AutoStock => {
            let melodic = counts.iter().enumerate().any(|(i, n)| i != 9 && *n > 0);
            for (i, dest) in map.iter_mut().enumerate() { if i != 9 || !melodic { *dest = Some(1); } }
        }
        Routing::AutoFour => {
            let active: Vec<usize> = (0..16).filter(|&i| counts[i] > 0).collect();
            if active.iter().all(|&i| i < 4) { for i in 0..4 { map[i] = Some(i as u8); } }
            else {
                let drums = counts[9] > 0;
                let mut melodic: Vec<usize> = active.into_iter().filter(|&i| i != 9).collect();
                melodic.sort_by_key(|&i| (std::cmp::Reverse(counts[i]), i));
                let slots = if drums { 3 } else { 4 };
                for (rank, &src) in melodic.iter().enumerate() { map[src] = Some(rank.min(slots - 1) as u8); }
                if drums { map[9] = Some(3); }
            }
        }
    }
    map
}

pub struct Analysis { pub tracks: usize, pub notes: [usize; 16], pub map: [Option<u8>; 16], pub route: Routing, pub has_sysex: bool }

pub fn recommended(firmware: Option<&str>) -> Routing {
    let stem = firmware.and_then(|p| Path::new(p).file_stem()).and_then(|s| s.to_str()).unwrap_or("");
    match stem { "mvave-v15" => Routing::AutoStock, "felucca" | "rainbow" => Routing::AutoFour, _ => Routing::Original }
}

pub fn analyze(path: &Path, route: Routing) -> Result<Analysis, String> {
    let bytes = read_file(path)?;
    let smf = Smf::parse(&bytes).map_err(|e| format!("Could not read the MIDI file: {e}"))?;
    // Check all supported timing/format rules before showing a playable recommendation.
    compile(&bytes, Routing::Original)?;
    let notes = note_counts(&smf);
    let has_sysex = smf.tracks.iter().flatten().any(|e| matches!(e.kind, TrackEventKind::SysEx(_) | TrackEventKind::Escape(_)));
    Ok(Analysis { tracks: smf.tracks.len(), notes, map: plan(route, &notes), route, has_sysex })
}

/// Merge format 0/1 tracks by tick, applying the tempo map without accumulating rounding error.
fn compile(bytes: &[u8], route: Routing) -> Result<Vec<Event>, String> {
    let smf = Smf::parse(bytes).map_err(|e| format!("Could not read the MIDI file: {e}"))?;
    if smf.header.format == Format::Sequential { return Err("MIDI format 2 (independent sequences) is not supported yet.".into()); }
    let ppq = match smf.header.timing {
        Timing::Metrical(t) if t.as_int() > 0 => t.as_int() as u128,
        _ => return Err("MIDI files with SMPTE time code are not supported yet.".into()),
    };
    if matches!(route, Routing::All(c) if c >= 16) { return Err("Ogiltig MIDI-kanal.".into()); }
    let map = plan(route, &note_counts(&smf));
    enum Item { Tempo(u32), Midi(Vec<u8>) }
    let mut merged = Vec::new();
    for (track, events) in smf.tracks.iter().enumerate() {
        let mut tick = 0u64;
        for (index, event) in events.iter().enumerate() {
            tick = tick.checked_add(event.delta.as_int() as u64).ok_or("The MIDI file's timing values are too large.")?;
            let item = match event.kind {
                TrackEventKind::Meta(MetaMessage::Tempo(t)) if t.as_int() > 0 => Some(Item::Tempo(t.as_int())),
                TrackEventKind::Midi { channel: ch, message } => {
                    let Some(dest) = map[ch.as_int() as usize] else { continue };
                    if matches!(route, Routing::AutoStock | Routing::AutoFour) && matches!(message, midly::MidiMessage::ProgramChange { .. }) { continue; }
                    let mut data = Vec::with_capacity(3);
                    LiveEvent::Midi { channel: dest.into(), message }
                        .write(&mut data).map_err(|_| "Could not parse a MIDI message.")?;
                    Some(Item::Midi(data))
                }
                // SysEx is intentionally not replayed: firmware-specific dumps are not note data.
                _ => None,
            };
            if let Some(item) = item {
                if merged.len() >= MAX_EVENTS { return Err("The MIDI file has too many events.".into()); }
                merged.push((tick, track, index, item));
            }
        }
    }
    merged.sort_by_key(|e| (e.0, e.1, e.2));
    let (mut tempo, mut last, mut ns, mut remainder) = (500_000u32, 0u64, 0u128, 0u128);
    let mut out = Vec::new();
    for (tick, _, _, item) in merged {
        let advance = (tick - last) as u128 * tempo as u128 * 1000 + remainder;
        ns = ns.checked_add(advance / ppq).ok_or("The MIDI file is too long.")?;
        remainder = advance % ppq; last = tick;
        match item {
            Item::Tempo(t) => tempo = t,
            Item::Midi(bytes) => {
                let nanos = u64::try_from(ns).map_err(|_| "The MIDI file is too long.")?;
                out.push(Event { at: Duration::from_nanos(nanos), bytes });
            }
        }
    }
    if out.is_empty() { return Err("The MIDI file has no playable channel events.".into()); }
    Ok(out)
}

#[derive(Default)]
pub struct Player { worker: Option<(Arc<AtomicBool>, thread::JoinHandle<()>)> }

impl Player {
    pub fn start(&mut self, path: &Path, route: Routing, tx: mpsc::Sender<Action>) -> Result<(), String> {
        let bytes = read_file(path)?;
        let events = compile(&bytes, route)?;
        self.stop();
        let cancel = Arc::new(AtomicBool::new(false));
        let flag = cancel.clone();
        let handle = thread::spawn(move || {
            let start = Instant::now();
            let mut active = [[false; 128]; 16];
            let mut sustain = [false; 16];
            for event in events {
                while !flag.load(Ordering::Relaxed) && start.elapsed() < event.at {
                    thread::sleep(event.at.saturating_sub(start.elapsed()).min(Duration::from_millis(5)));
                }
                if flag.load(Ordering::Relaxed) { break; }
                let data = &event.bytes;
                if data.len() >= 3 {
                    let ch = (data[0] & 15) as usize;
                    match data[0] & 0xf0 {
                        0x90 => active[ch][data[1] as usize] = data[2] != 0,
                        0x80 => active[ch][data[1] as usize] = false,
                        0xb0 if data[1] == 64 => sustain[ch] = data[2] >= 64,
                        _ => {}
                    }
                }
                for &b in data { if tx.send(Action::Midi { b }).is_err() { return; } }
            }
            // Release only notes and sustain introduced by this file, on its used channels.
            for ch in 0..16 {
                if sustain[ch] { for b in [0xb0 | ch as u8, 64, 0] { let _ = tx.send(Action::Midi { b }); } }
                for key in 0..128 { if active[ch][key] { for b in [0x80 | ch as u8, key as u8, 0] { let _ = tx.send(Action::Midi { b }); } } }
            }
        });
        self.worker = Some((cancel, handle));
        Ok(())
    }
    pub fn stop(&mut self) { if let Some((flag, handle)) = self.worker.take() { flag.store(true, Ordering::Relaxed); let _ = handle.join(); } }
}
impl Drop for Player { fn drop(&mut self) { self.stop(); } }

#[cfg(test)]
mod tests {
    use super::*;
    fn sample() -> Vec<u8> {
        let mut file = b"MThd\0\0\0\x06\0\x01\0\x02\x01\xe0".to_vec();
        let tempo = [0x00,0xff,0x51,0x03,0x07,0xa1,0x20, 0x83,0x60,0xff,0x51,0x03,0x03,0xd0,0x90, 0x00,0xff,0x2f,0x00];
        let notes = [0x00,0x90,60,100, 0x83,0x60,0x80,60,0, 0x83,0x60,0x90,64,100, 0x00,0xff,0x2f,0x00];
        for track in [&tempo[..], &notes[..]] { file.extend_from_slice(b"MTrk"); file.extend_from_slice(&(track.len() as u32).to_be_bytes()); file.extend_from_slice(track); }
        file
    }
    #[test]
    fn merges_tracks_and_obeys_tempo_changes() {
        let events = compile(&sample(), Routing::Original).unwrap();
        assert_eq!(events.len(), 3);
        assert_eq!(events[0].at, Duration::ZERO);
        assert_eq!(events[1].at, Duration::from_millis(500));
        assert_eq!(events[2].at, Duration::from_millis(750));
    }
    #[test]
    fn channels_can_be_preserved_or_remapped() {
        assert_eq!(compile(&sample(), Routing::Original).unwrap()[0].bytes, [0x90,60,100]);
        assert_eq!(compile(&sample(), Routing::All(1)).unwrap()[0].bytes, [0x91,60,100]);
    }
    #[test]
    fn stock_auto_maps_melodic_channels_and_skips_drums() {
        let mut notes = [0; 16]; notes[0] = 100; notes[4] = 20; notes[9] = 200;
        let map = plan(Routing::AutoStock, &notes);
        assert_eq!((map[0], map[4], map[9]), (Some(1), Some(1), None));
        notes[0] = 0; notes[4] = 0;
        assert_eq!(plan(Routing::AutoStock, &notes)[9], Some(1)); // drum-only file is still playable
        assert_eq!(compile(&sample(), Routing::AutoStock).unwrap()[0].bytes, [0x91,60,100]);
    }
    #[test]
    fn stock_auto_filters_drum_notes_and_program_changes_only_in_auto_mode() {
        let mut file = b"MThd\0\0\0\x06\0\x00\0\x01\x01\xe0".to_vec();
        let track = [0x00,0xc0,7, 0x00,0x90,60,100, 0x00,0x99,36,110, 0x00,0xff,0x2f,0x00];
        file.extend_from_slice(b"MTrk"); file.extend_from_slice(&(track.len() as u32).to_be_bytes()); file.extend_from_slice(&track);
        let auto = compile(&file, Routing::AutoStock).unwrap();
        assert_eq!(auto.len(), 1);
        assert_eq!(auto[0].bytes, [0x91, 60, 100]);
        assert_eq!(compile(&file, Routing::Original).unwrap().len(), 3);
    }
    #[test]
    fn four_track_auto_preserves_simple_files_and_maps_extra_channels() {
        let mut notes = [0; 16]; notes[0] = 3; notes[3] = 7;
        let identity = plan(Routing::AutoFour, &notes);
        assert_eq!((identity[0], identity[3]), (Some(0), Some(3)));
        notes[7] = 20; notes[9] = 40; notes[11] = 10; notes[12] = 8;
        let mapped = plan(Routing::AutoFour, &notes);
        assert_eq!(mapped[9], Some(3));
        assert_eq!(mapped[7], Some(0)); // most notes gets first track
        assert!((0..16).filter(|&i| notes[i] > 0).all(|i| mapped[i].is_some_and(|c| c < 4)));
    }
    #[test]
    fn recommendations_are_limited_to_known_firmwares() {
        assert_eq!(recommended(Some("/x/mvave-v15.fwsc")), Routing::AutoStock);
        assert_eq!(recommended(Some("/x/rainbow.fwsc")), Routing::AutoFour);
        assert_eq!(recommended(Some("/x/unknown.fwsc")), Routing::Original);
    }
    #[test]
    fn analysis_reports_the_actual_automatic_mapping() {
        let path = std::env::temp_dir().join(format!("fm1-midi-analysis-test-{}.mid", std::process::id()));
        std::fs::write(&path, sample()).unwrap();
        let a = analyze(&path, Routing::AutoStock).unwrap();
        assert_eq!(a.tracks, 2);
        assert_eq!(a.notes[0], 2);
        assert_eq!(a.map[0], Some(1));
        assert!(!a.has_sysex);
        let _ = std::fs::remove_file(path);
    }
    #[test]
    fn rejects_unsupported_format_and_bad_files() {
        let mut b = sample(); b[9] = 2;
        assert!(compile(&b, Routing::Original).unwrap_err().contains("format 2"));
        assert!(compile(b"not midi", Routing::Original).is_err());
    }
    #[test]
    fn optional_external_midi_files_parse() {
        let Some(paths) = std::env::var_os("FM1_TEST_MIDI_FILES") else { return };
        for path in std::env::split_paths(&paths) {
            let events = compile(&std::fs::read(&path).unwrap(), Routing::Original).unwrap();
            assert!(!events.is_empty(), "{}", path.display());
            for route in [Routing::Original, Routing::AutoStock, Routing::AutoFour] {
                let info = analyze(&path, route).unwrap();
                assert!(info.tracks > 0);
            }
        }
    }
    #[test]
    fn stopping_releases_a_note_started_by_the_file() {
        let path = std::env::temp_dir().join(format!("fm1-midi-test-{}.mid", std::process::id()));
        std::fs::write(&path, sample()).unwrap();
        let (tx, rx) = mpsc::channel();
        let mut player = Player::default();
        player.start(&path, Routing::All(1), tx).unwrap();
        let read_byte = || match rx.recv_timeout(Duration::from_secs(2)).unwrap() { Action::Midi { b } => b, _ => panic!("not MIDI") };
        assert_eq!([read_byte(), read_byte(), read_byte()], [0x91, 60, 100]);
        player.stop();
        assert_eq!([read_byte(), read_byte(), read_byte()], [0x81, 60, 0]);
        let _ = std::fs::remove_file(path);
    }
    #[test]
    fn file_note_reaches_the_stock_firmware_and_changes_audio() {
        let fw = concat!(env!("CARGO_MANIFEST_DIR"), "/../../reference/firmwares/mvave-v15.fwsc");
        if !Path::new(fw).exists() { return; }
        let args = vec!["fm1-live".to_owned(), "--fwsc".to_owned(), fw.to_owned(), "--mhz".to_owned(), "240".to_owned()];
        let opts = crate::parse_args(args).unwrap();
        let (mut played, mut quiet) = (crate::Machine::new(&opts).unwrap(), crate::Machine::new(&opts).unwrap());
        for machine in [&mut played, &mut quiet] {
            while machine.soc.periph.ms() < 2500 { machine.run(100_000).unwrap(); }
            machine.soc.periph.audio.clear();
        }
        let path = std::env::temp_dir().join(format!("fm1-midi-audio-test-{}.mid", std::process::id()));
        std::fs::write(&path, sample()).unwrap();
        let (tx, rx) = mpsc::channel();
        let mut player = Player::default();
        player.start(&path, Routing::All(1), tx).unwrap(); // stock firmware: channel 2
        for _ in 0..3 { played.soc.periph.apply(&rx.recv_timeout(Duration::from_secs(2)).unwrap()); }
        for machine in [&mut played, &mut quiet] {
            let until = machine.soc.periph.ms() + 500;
            while machine.soc.periph.ms() < until { machine.run(100_000).unwrap(); }
        }
        player.stop();
        let _ = std::fs::remove_file(path);
        assert!(played.soc.periph.audio.len() > 1000);
        assert_ne!(played.soc.periph.audio, quiet.soc.periph.audio, "MIDI note did not alter the stock firmware's audio");
    }
}
