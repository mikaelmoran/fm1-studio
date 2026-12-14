//! Native controls attached to the emulator's own macOS window.
use std::{ffi::{CStr, CString}, path::PathBuf};
use libloading::Library;

pub struct Studio {
    _lib: Library,
    poll: unsafe extern "C" fn() -> *mut std::ffi::c_char,
    mouse: unsafe extern "C" fn(*mut f32, *mut f32) -> i32,
    show_error: unsafe extern "C" fn(*const std::ffi::c_char),
    show_midi_analysis: unsafe extern "C" fn(*const std::ffi::c_char),
}

pub enum Change {
    Live { theme: &'static crate::panel::Theme, latency: f64 },
    MidiAnalyze { path: PathBuf },
    MidiStart { path: PathBuf, route: crate::midifile::Routing },
    MidiStop,
    Restart(Vec<String>, bool),
}

fn parse_live(value: &serde_json::Value) -> Option<Change> {
    let theme = crate::panel::Theme::try_by_name(value["theme"].as_str()?)?;
    let ms = value["latency"].as_str()?.parse::<f64>().ok()?;
    if (1.0..=500.0).contains(&ms) { Some(Change::Live { theme, latency: ms }) } else { None }
}

impl Studio {
    pub fn attach(window: *mut std::ffi::c_void) -> Option<Self> {
        let path = std::env::var_os("FM1_STUDIO_BRIDGE")?;
        unsafe {
            let lib = match Library::new(path) { Ok(lib) => lib, Err(e) => { eprintln!("FM1 Studio: kunde inte läsa fönsterkontroller: {e}"); return None; } };
            let attach: unsafe extern "C" fn(*mut std::ffi::c_void) = *lib.get(b"fm1_studio_attach\0").ok()?;
            let poll = *lib.get(b"fm1_studio_poll\0").ok()?;
            let mouse = *lib.get(b"fm1_studio_mouse\0").ok()?;
            let show_error = *lib.get(b"fm1_studio_error\0").ok()?;
            let show_midi_analysis = *lib.get(b"fm1_studio_midi_analysis\0").ok()?;
            attach(window);
            eprintln!("FM1 Studio: inbyggda fönsterkontroller laddade");
            Some(Self { _lib: lib, poll, mouse, show_error, show_midi_analysis })
        }
    }

    pub fn mouse(&self) -> Option<(f32, f32)> {
        let (mut x, mut y) = (0.0, 0.0);
        if unsafe { (self.mouse)(&mut x, &mut y) } != 0 { Some((x, y)) } else { None }
    }

    pub fn show_error(&self, message: &str) {
        if let Ok(message) = CString::new(message) { unsafe { (self.show_error)(message.as_ptr()); } }
    }
    pub fn show_midi_analysis(&self, json: &str) {
        if let Ok(json) = CString::new(json) { unsafe { (self.show_midi_analysis)(json.as_ptr()); } }
    }

    pub fn next(&self) -> Option<Change> {
        let raw = unsafe { (self.poll)() };
        if raw.is_null() { return None; }
        let text = unsafe { CStr::from_ptr(raw).to_string_lossy().into_owned() };
        unsafe { free(raw.cast()); }
        let value: serde_json::Value = serde_json::from_str(&text).ok()?;
        if value["kind"].as_str() == Some("midi_stop") { return Some(Change::MidiStop); }
        if value["kind"].as_str() == Some("midi_analyze") { return Some(Change::MidiAnalyze { path: PathBuf::from(value["path"].as_str()?) }); }
        if value["kind"].as_str() == Some("midi_start") {
            let path = PathBuf::from(value["path"].as_str()?);
            let route = match value["mode"].as_str()? {
                "auto_stock" => crate::midifile::Routing::AutoStock,
                "auto_four" => crate::midifile::Routing::AutoFour,
                "original" => crate::midifile::Routing::Original,
                "all" => crate::midifile::Routing::All(value["channel"].as_u64().filter(|c| *c < 16)? as u8),
                _ => return None,
            };
            return Some(Change::MidiStart { path, route });
        }
        if value["kind"].as_str() == Some("live") {
            return parse_live(&value);
        }
        let fw = value["firmware"].as_str()?;
        let data = std::fs::read(fw).ok()?;
        let mut hash = 14695981039346656037u64;
        for b in data { hash = (hash ^ b as u64).wrapping_mul(1099511628211); }
        let bank = value["bank"].as_str().filter(|s| !s.is_empty());
        if let Some(bank) = bank {
            let data = std::fs::read(bank).ok()?;
            hash = (hash ^ 255).wrapping_mul(1099511628211);
            for b in data { hash = (hash ^ b as u64).wrapping_mul(1099511628211); }
        }
        let folder = PathBuf::from(std::env::var_os("FM1_STUDIO_SUPPORT")?);
        let flash = folder.join(format!("{hash:x}.flash"));
        let mhz = value["mhz"].as_str().unwrap_or("240");
        let latency = value["latency"].as_str().unwrap_or("12");
        let theme = value["theme"].as_str().filter(|s| crate::panel::Theme::try_by_name(s).is_some()).unwrap_or("studio");
        let mut args = vec!["--fwsc".into(), fw.into(), "--mhz".into(), mhz.into(), "--latency".into(), latency.into(), "--flash".into(), flash.to_string_lossy().into_owned(), "--theme".into(), theme.into()];
        if let Some(bank) = bank { args.extend(["--syx".into(), bank.into()]); }
        Some(Change::Restart(args, value["strict"].as_bool().unwrap_or(false)))
    }
}

extern "C" { fn free(ptr: *mut std::ffi::c_void); }

#[cfg(test)]
mod tests {
    use super::*;
    #[test]
    fn live_settings_validate_both_color_and_latency() {
        let value = serde_json::json!({ "theme": "purple", "latency": "12" });
        match parse_live(&value) {
            Some(Change::Live { theme, latency }) => {
                assert!(std::ptr::eq(theme, crate::panel::Theme::try_by_name("purple").unwrap()));
                assert_eq!(latency, 12.0);
            }
            _ => panic!("valid live settings rejected"),
        }
        assert!(parse_live(&serde_json::json!({"theme":"invalid", "latency":"12"})).is_none());
        assert!(parse_live(&serde_json::json!({"theme":"purple", "latency":"NaN"})).is_none());
    }
}
