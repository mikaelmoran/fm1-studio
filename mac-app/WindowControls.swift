import AppKit
import CryptoKit
import UniformTypeIdentifiers

/// The content types for file extensions (a .fwsc or .syx has no registered type of its own).
private func fileTypes(_ extensions: String...) -> [UTType] {
    extensions.map { UTType(filenameExtension: $0) ?? UTType(exportedAs: "se.local.fm1studio.\($0)") }
}

private final class Controls: NSObject, NSToolbarDelegate {
    weak var window: NSWindow?
    var pending: String?
    var pendingRestart = false
    var midiRequests: [String] = []
    let firmware = NSPopUpButton()
    let clock = NSPopUpButton()
    let latency = NSPopUpButton()
    let accuracy = NSPopUpButton()
    let theme = NSPopUpButton()
    var browser: FirmwareBrowser?
    let themes: [(String, String)] = [("Studio", "studio"), ("Grey", "default"), ("Light grey", "cool-gray"), ("Black", "black"), ("Orange", "orange"), ("Black and green", "black-green"), ("Purple", "purple"), ("White and blue", "white-blue"), ("Navy", "navy"), ("Brown", "brown"), ("Green", "green")]
    var fw = "", bank = ""
    var names: [[String: Any]] = []
    let resources = ProcessInfo.processInfo.environment["FM1_STUDIO_RESOURCES"] ?? ""
    var supportOverride: String?
    var quietFailures = false
    var support: String { supportOverride ?? ProcessInfo.processInfo.environment["FM1_STUDIO_SUPPORT"] ?? "" }
    var args = ProcessInfo.processInfo.arguments
    func arg(_ name: String, _ fallback: String = "") -> String { if let i = args.firstIndex(of: name), i + 1 < args.count { return args[i+1] }; return fallback }
    func button(_ title: String, _ action: Selector) -> NSButton { let b = NSButton(title: title, target: self, action: action); b.bezelStyle = .rounded; b.sizeToFit(); return b }
    func setup(_ window: NSWindow) {
        self.window = window
        fw = arg("--fwsc"); bank = arg("--syx")
        names = Controls.loadCatalogue(URL(fileURLWithPath: support).appendingPathComponent("library.json")) ?? Controls.loadCatalogue(URL(fileURLWithPath: resources).appendingPathComponent("library.json")) ?? []
        rebuildFirmwareMenu()
        firmware.target = self; firmware.action = #selector(chooseFirmware); firmware.frame = NSRect(x: 0, y: 0, width: 200, height: 26)
        clock.addItems(withTitles: ["240 MHz", "160 MHz", "100 MHz"]); clock.selectItem(withTitle: arg("--mhz", "240") + " MHz"); clock.target = self; clock.action = #selector(changed)
        latency.addItems(withTitles: ["12 ms", "25 ms", "50 ms"]); latency.selectItem(withTitle: arg("--latency", "12") + " ms"); latency.target = self; latency.action = #selector(latencyChanged)
        accuracy.addItems(withTitles: ["Fast", "Accurate"]); accuracy.selectItem(at: ProcessInfo.processInfo.environment["FM1_STRICT"] == nil ? 0 : 1); accuracy.target = self; accuracy.action = #selector(changed)
        theme.addItems(withTitles: themes.map { $0.0 }); theme.selectItem(at: themes.firstIndex { $0.1 == arg("--theme", "studio") } ?? 0); theme.target = self; theme.action = #selector(themeChanged)
        clock.sizeToFit(); latency.sizeToFit(); accuracy.sizeToFit(); theme.sizeToFit()
        let bar = NSToolbar(identifier: "FM1IntegratedToolbar"); bar.delegate = self; bar.displayMode = .iconAndLabel; bar.allowsUserCustomization = false; window.toolbar = bar
        window.titleVisibility = .visible
        installMenu()
        // (1.0 shipped the library inside the app: a firmware it ran is downloaded and started again)
        if let want = ProcessInfo.processInfo.environment["FM1_STUDIO_WANT"], names.contains(where: { $0["id"] as? String == want }) {
            DispatchQueue.main.async { self.run(want) }
        }
        refreshCatalogue()
    }
    /// The firmware menu from the catalogue: a title shared by several packages, three "Felucca"s,
    /// gets the author and the version (`addItem(withTitle:)` would also have dropped all but the
    /// last); ↓ marks a package not downloaded yet, ↻ one with a newer version in the catalogue.
    func rebuildFirmwareMenu() {
        firmware.removeAllItems()
        for (entry, title) in zip(names, Controls.uniqueTitles(names)) {
            guard let id = entry["id"] as? String, entry["name"] is String else { continue }
            let item = NSMenuItem(title: title + Controls.marker(state(id)), action: nil, keyEquivalent: ""); item.representedObject = id
            firmware.menu?.addItem(item)
            if URL(fileURLWithPath: pathFor(id)).standardizedFileURL.path == URL(fileURLWithPath: fw).standardizedFileURL.path { firmware.select(firmware.lastItem) }
        }
        if !names.contains(where: { ($0["id"] as? String).map(pathFor) == fw }) { firmware.insertItem(withTitle: URL(fileURLWithPath: fw).lastPathComponent, at: 0); firmware.selectItem(at: 0) }
    }
    /// The catalogue in a file, if it is one: entries with an id, a name, an https url and a
    /// SHA-256 (a broken or foreign file is not taken in place of the app's own).
    static func loadCatalogue(_ url: URL) -> [[String: Any]]? {
        guard let data = try? Data(contentsOf: url) else { return nil }
        return parseCatalogue(data)
    }
    static func parseCatalogue(_ data: Data) -> [[String: Any]]? {
        guard let json = try? JSONSerialization.jsonObject(with: data) as? [[String: Any]], json.count >= 100 else { return nil }
        let ok = json.allSatisfy { e in
            guard let id = e["id"] as? String, !id.isEmpty, !id.contains("/"), !id.hasPrefix("."), e["name"] is String else { return false }
            if id == "mvave-v15" { return true }
            guard let u = e["url"] as? String, u.hasPrefix("https://"), let h = e["sha256"] as? String, h.count == 64 else { return false }
            return true
        }
        return ok ? json : nil
    }
    /// The library as published in FM1 Studio's repository: new packages and new versions of
    /// those listed, each with the hash of the version boot tested there. Kept in Application
    /// Support and used from then on; the menu is rebuilt when it changed. `done` gets the number
    /// of packages new or with a new version, nil if the library could not be fetched.
    static let catalogueURL = URL(string: "https://raw.githubusercontent.com/mikaelmoran/fm1-studio/main/mac-app/library.json")!
    func refreshCatalogue(_ done: ((Int?) -> Void)? = nil) {
        URLSession.shared.dataTask(with: Controls.catalogueURL) { data, response, _ in
            let fresh = (response as? HTTPURLResponse)?.statusCode == 200 ? data.flatMap(Controls.parseCatalogue) : nil
            DispatchQueue.main.async {
                guard let fresh = fresh, let data = data else { done?(nil); return }
                var old: [String: String] = [:]
                for e in self.names { if let id = e["id"] as? String { old[id] = e["sha256"] as? String ?? "" } }
                let news = fresh.filter { e in guard let id = e["id"] as? String else { return false }; return old[id] != (e["sha256"] as? String ?? "") }.count
                if !NSArray(array: fresh).isEqual(to: self.names) {
                    try? FileManager.default.createDirectory(atPath: self.support, withIntermediateDirectories: true)
                    try? data.write(to: URL(fileURLWithPath: self.support).appendingPathComponent("library.json"), options: .atomic)
                    self.names = fresh; self.rebuildFirmwareMenu(); self.browser?.reload(fresh)
                }
                done?(news)
            }
        }.resume()
    }
    @objc func checkForUpdates() {
        refreshCatalogue { found in
            let alert = NSAlert()
            let updates = self.names.filter { self.state($0["id"] as? String ?? "") == .update }.count
            switch found {
            case nil: alert.messageText = "The library could not be checked"; alert.informativeText = "FM1 Studio's library on GitHub could not be reached."
            case 0?: alert.messageText = "The library is up to date"; alert.informativeText = "\(self.names.count) packages." + (updates > 0 ? " \(updates) of yours have a newer version, marked ↻." : "")
            case let n?: alert.messageText = "The library was updated"; alert.informativeText = "\(n) new packages or versions." + (updates > 0 ? " \(updates) of yours have a newer version, marked ↻: choose Update in the library." : "")
            }
            alert.runModal()
        }
    }
    @objc func openNotices() { openText(URL(fileURLWithPath: resources).appendingPathComponent("third-party/THIRD-PARTY-NOTICES.md")) }
    @objc func openLicenceFolder() { NSWorkspace.shared.activateFileViewerSelecting([URL(fileURLWithPath: resources).appendingPathComponent("third-party/licenses")]) }
    @objc func openProject() { NSWorkspace.shared.open(URL(string: "https://github.com/mikaelmoran/fm1-studio")!) }
    let themeMenu = NSMenu(title: "Colour")
    /// The menu bar, in place of minifb's English one. Its Quit ended the process at once
    /// (`terminate:`), before the emulator saved the flash: Avsluta closes the window as the
    /// close button does, and the emulator saves and quits as after it.
    func installMenu() {
        func item(_ title: String, _ action: Selector?, _ key: String = "", _ mods: NSEvent.ModifierFlags = .command, target: AnyObject? = nil) -> NSMenuItem {
            let i = NSMenuItem(title: title, action: action, keyEquivalent: key)
            i.keyEquivalentModifierMask = mods
            i.target = target ?? (action == nil ? nil : self)
            return i
        }
        func top(_ title: String, _ items: [NSMenuItem]) -> NSMenuItem {
            let m = NSMenu(title: title); items.forEach { m.addItem($0) }
            let i = NSMenuItem(title: title, action: nil, keyEquivalent: ""); i.submenu = m; return i
        }
        let app = NSApplication.shared
        let bar = NSMenu()
        bar.addItem(top("FM1 Studio", [
            item("About FM1 Studio", #selector(NSApplication.orderFrontStandardAboutPanel(_:)), target: app),
            item("Check for Library Updates…", #selector(checkForUpdates)),
            .separator(),
            item("Hide FM1 Studio", #selector(NSApplication.hide(_:)), "h", target: app),
            item("Hide Others", #selector(NSApplication.hideOtherApplications(_:)), "h", [.command, .option], target: app),
            item("Show All", #selector(NSApplication.unhideAllApplications(_:)), target: app),
            .separator(),
            item("Quit FM1 Studio", #selector(quit), "q"),
        ]))
        bar.addItem(top("File", [
            item("Firmware Library…", #selector(openBrowser), "l"),
            item("Open Firmware…", #selector(openFirmware), "o"),
            .separator(),
            item("Choose DX7 Bank…", #selector(openBank), "b"),
            item("Clear DX7 Bank", #selector(clearBank)),
            .separator(),
            item("Play MIDI File…", #selector(playMidiFile), "m", [.command, .shift]),
            item("Stop MIDI", #selector(stopMidiFile), "."),
        ]))
        for (k, t) in themes.enumerated() { let i = item(t.0, #selector(pickTheme(_:))); i.tag = k; themeMenu.addItem(i) }
        let colors = NSMenuItem(title: "Colour", action: nil, keyEquivalent: ""); colors.submenu = themeMenu
        bar.addItem(top("View", [colors]))
        bar.addItem(top("Window", [item("Minimize", #selector(NSWindow.performMiniaturize(_:)), "m", target: window)]))
        let help = top("Help", [
            item("Third-Party Notices", #selector(openNotices)),
            item("Licence Files", #selector(openLicenceFolder)),
            .separator(),
            item("FM1 Studio on GitHub", #selector(openProject)),
        ])
        bar.addItem(help); app.helpMenu = help.submenu
        app.mainMenu = bar
        markTheme()
    }
    func markTheme() { for i in themeMenu.items { i.state = i.tag == theme.indexOfSelectedItem ? .on : .off } }
    @objc func pickTheme(_ sender: NSMenuItem) { theme.selectItem(at: sender.tag); themeChanged() }
    @objc func quit() { window?.performClose(nil) }
    /// Menu titles for the catalogue's entries, in its order: the name, then for a name several
    /// share the author, then the version, then the id, until each title is its own.
    static func uniqueTitles(_ entries: [[String: Any]]) -> [String] {
        let field = { (e: [String: Any], k: String) in (e[k] as? String ?? "").trimmingCharacters(in: .whitespaces) }
        var titles = entries.map { field($0, "name") }
        for extra in ["author", "version", "id"] {
            let counts = Dictionary(titles.map { ($0, 1) }, uniquingKeysWith: +)
            for (k, e) in entries.enumerated() where counts[titles[k], default: 0] > 1 {
                let more = field(e, extra)
                if more.isEmpty { continue }
                titles[k] = titles[k].hasSuffix(")") ? String(titles[k].dropLast()) + ", \(more))" : titles[k] + " (\(more))"
            }
        }
        return titles
    }
    /// M-VAVE's V15 ships in the app; every other package is downloaded from its source when it
    /// is first chosen, and kept in Application Support/FM1 Studio/firmwares/.
    static let notDownloaded = "  ↓"
    enum PackageState { case bundled, missing, downloaded, update }
    static func marker(_ s: PackageState) -> String { s == .missing ? notDownloaded : s == .update ? "  ↻" : "" }
    /// SHA-256 of downloaded files, by id (read once; dropped when the file changes)
    var hashes: [String: String] = [:]
    func state(_ id: String) -> PackageState {
        if id == "mvave-v15" { return .bundled }
        guard isInstalled(id) else { return .missing }
        guard let want = names.first(where: { $0["id"] as? String == id })?["sha256"] as? String else { return .downloaded }
        if hashes[id] == nil, let data = FileManager.default.contents(atPath: pathFor(id)) { hashes[id] = Controls.sha256(data) }
        return hashes[id] == want ? .downloaded : .update
    }
    static func sha256(_ data: Data) -> String { SHA256.hash(data: data).map { String(format: "%02x", $0) }.joined() }
    func markMenu(_ id: String) {
        guard let item = firmware.itemArray.first(where: { $0.representedObject as? String == id }) else { return }
        var title = item.title
        for m in [Controls.notDownloaded, "  ↻"] where title.hasSuffix(m) { title = String(title.dropLast(m.count)) }
        item.title = title + Controls.marker(state(id))
    }
    /// A downloaded package removed (not the one running, not V15); its flash saves stay.
    func remove(_ id: String) {
        guard state(id) != .bundled, state(id) != .missing, pathFor(id) != fw else { return }
        try? FileManager.default.removeItem(atPath: pathFor(id)); hashes[id] = nil; markMenu(id)
    }
    /// The package's licence file in the app, from third-party/index.json (`make-third-party.py`).
    func licenceFile(_ id: String) -> URL? {
        let dir = URL(fileURLWithPath: resources).appendingPathComponent("third-party")
        guard let data = try? Data(contentsOf: dir.appendingPathComponent("index.json")), let index = (try? JSONSerialization.jsonObject(with: data)) as? [String: String], let file = index[id] else { return nil }
        return dir.appendingPathComponent(file)
    }
    func pathFor(_ id: String) -> String { id == "mvave-v15" ? URL(fileURLWithPath: resources).appendingPathComponent("mvave-v15.fwsc").path : URL(fileURLWithPath: support).appendingPathComponent("firmwares/\(id).fwsc").path }
    func isInstalled(_ id: String) -> Bool { FileManager.default.isReadableFile(atPath: pathFor(id)) }
    var downloading: String?
    /// The package on disk, downloaded first if it is not: from the catalogue's `url`, kept only
    /// with the catalogue's SHA-256 (the version that was checked), then `done` on the main thread.
    func ensure(_ id: String, replace: Bool = false, _ done: @escaping (Bool) -> Void) {
        if isInstalled(id) && !replace { return done(true) }
        guard downloading == nil else { return done(false) }
        guard let entry = names.first(where: { $0["id"] as? String == id }), let link = entry["url"] as? String, let url = URL(string: link), url.scheme == "https", let want = entry["sha256"] as? String else {
            failed("The library has no download address for this package."); return done(false)
        }
        let name = entry["name"] as? String ?? id
        downloading = id; window?.subtitle = "Downloading \(name) from \(url.host ?? "the source")…"
        URLSession.shared.dataTask(with: url) { data, response, error in
            var problem: String?
            if let error = error { problem = error.localizedDescription }
            else if let http = response as? HTTPURLResponse, http.statusCode != 200 { problem = "The server answered \(http.statusCode)." }
            else if let data = data, data.count > 8 << 20 { problem = "The file is too large to be a firmware." }
            else if let data = data, Controls.sha256(data) != want { problem = "The file at the source is not the version in the library (its checksum does not match). It may have been updated." }
            if problem == nil, let data = data {
                let dest = URL(fileURLWithPath: self.pathFor(id))
                do {
                    try FileManager.default.createDirectory(at: dest.deletingLastPathComponent(), withIntermediateDirectories: true)
                    try data.write(to: dest, options: .atomic)
                } catch { problem = error.localizedDescription }
            }
            DispatchQueue.main.async {
                self.downloading = nil; self.window?.subtitle = ""
                if let problem = problem { self.failed("\(name) could not be downloaded from \(link).\n\n\(problem)"); return done(false) }
                self.hashes[id] = nil; self.markMenu(id)
                done(true)
            }
        }.resume()
    }
    func failed(_ text: String) { if quietFailures { return }; let alert = NSAlert(); alert.messageText = "Firmware could not be downloaded"; alert.informativeText = text; alert.runModal() }
    /// The menu back on the firmware that runs (after a download that failed).
    func selectRunning() { if let item = firmware.itemArray.first(where: { ($0.representedObject as? String).map(pathFor) == fw }) { firmware.select(item) } else { firmware.selectItem(at: 0) } }
    func run(_ id: String, update: Bool = false) {
        ensure(id, replace: update) { ok in
            guard ok else { return self.selectRunning() }
            let path = self.pathFor(id)
            if let item = self.firmware.itemArray.first(where: { $0.representedObject as? String == id }) { self.firmware.select(item) }
            guard update || URL(fileURLWithPath: path).standardizedFileURL != URL(fileURLWithPath: self.fw).standardizedFileURL else { return }
            self.fw = path; self.changed()
        }
    }
    @objc func chooseFirmware() { guard let id = firmware.selectedItem?.representedObject as? String else { return }; run(id) }
    @objc func openFirmware() { let p = NSOpenPanel(); p.allowedContentTypes = fileTypes("fwsc"); if p.runModal() == .OK, let path = p.url?.path { fw = path; changed() } }
    @objc func openBrowser() {
        guard let window = window, browser == nil else { return }
        let picker = FirmwareBrowser(entries: names, resources: resources, selectedPath: fw, state: { [weak self] id in self?.state(id) ?? .missing })
        browser = picker
        picker.onClose = { [weak self] in self?.browser = nil }
        picker.onChoose = { [weak self] id, update in self?.run(id, update: update) }
        picker.onRemove = { [weak self] id in self?.remove(id) }
        picker.canRemove = { [weak self] id in guard let self = self else { return false }; return (self.state(id) == .downloaded || self.state(id) == .update) && self.pathFor(id) != self.fw }
        picker.licence = { [weak self] id in self?.licenceFile(id) }
        window.beginSheet(picker.window)
    }
    @objc func openBank() { let p = NSOpenPanel(); p.allowedContentTypes = fileTypes("syx"); if p.runModal() == .OK, let path = p.url?.path { bank = path; changed() } }
    @objc func clearBank() { bank = ""; changed() }
    @objc func playMidiFile() {
        let picker = NSOpenPanel(); picker.allowedContentTypes = fileTypes("mid", "midi"); picker.title = "Choose a MIDI file"
        guard picker.runModal() == .OK, let url = picker.url else { return }
        enqueueMidi(["kind": "midi_analyze", "path": url.path])
    }
    func showMidiAnalysis(_ info: [String: Any]) {
        guard let path = info["path"] as? String, let notes = info["notes"] as? [Int], let map = info["map"] as? [Any], notes.count == 16, map.count == 16 else { return }
        let mode = info["mode"] as? String ?? "original"
        let active = (0..<16).filter { notes[$0] > 0 }
        let channels = active.isEmpty ? "No note events were found." : "Channels with notes: " + active.map { "\($0 + 1) (\(notes[$0]))" }.joined(separator: ", ") + "."
        let mapping = active.map { i in (map[i] as? Int).map { "\(i + 1) → \($0 + 1)" } ?? "\(i + 1) skipped" }.joined(separator: ", ")
        var explanation: String
        switch mode {
        case "auto_stock": explanation = "Automatic for V15: \(mapping). Melody channels are merged into channel 2; drum channel 10 is skipped if there are melodies. Program changes are skipped."
        case "auto_four": explanation = "Automatic for Rainbow/Felucca: \(mapping). Assumes MIDI mode CH1–4; track 4 needs a drum sound if channel 10 is used. Program changes are skipped."
        default: explanation = "The receive channels of this firmware are unknown, so the automatic mapping keeps the file's channels."
        }
        if info["sysex"] as? Bool == true { explanation += " SysEx events are not played." }
        let alert = NSAlert(); alert.messageText = URL(fileURLWithPath: path).lastPathComponent
        alert.informativeText = "\(info["tracks"] as? Int ?? 0) tracks. \(channels)\n\n\(explanation)"
        alert.addButton(withTitle: "Play"); alert.addButton(withTitle: "Cancel")
        let choices = NSPopUpButton(frame: NSRect(x: 0, y: 0, width: 300, height: 26))
        choices.addItems(withTitles: ["Automatic mapping (recommended)", "Keep the file's channels"])
        for i in 1...16 { choices.addItem(withTitle: "Send everything to channel \(i)") }
        alert.accessoryView = choices
        guard alert.runModal() == .alertFirstButtonReturn else { return }
        let index = choices.indexOfSelectedItem
        if index == 0 { enqueueMidi(["kind": "midi_start", "path": path, "mode": mode]) }
        else if index == 1 { enqueueMidi(["kind": "midi_start", "path": path, "mode": "original"]) }
        else { enqueueMidi(["kind": "midi_start", "path": path, "mode": "all", "channel": index - 2]) }
    }
    @objc func stopMidiFile() { enqueueMidi(["kind": "midi_stop"]) }
    func enqueueMidi(_ request: [String: Any]) {
        guard let data = try? JSONSerialization.data(withJSONObject: request), let text = String(data: data, encoding: .utf8) else { return }
        midiRequests.append(text)
    }
    @objc func changed() { publish("restart") }
    @objc func themeChanged() { markTheme(); publish("theme") }
    @objc func latencyChanged() { publish("latency") }
    func publish(_ kind: String) {
        pendingRestart = pendingRestart || kind == "restart"
        let config: [String: Any] = ["kind": pendingRestart ? "restart" : "live", "firmware": fw, "bank": bank, "mhz": clock.titleOfSelectedItem?.components(separatedBy: " ").first ?? "240", "latency": latency.titleOfSelectedItem?.components(separatedBy: " ").first ?? "25", "strict": accuracy.indexOfSelectedItem == 1, "theme": themes[max(0, theme.indexOfSelectedItem)].1]
        guard let data = try? JSONSerialization.data(withJSONObject: config), let text = String(data: data, encoding: .utf8) else { return }
        try? data.write(to: URL(fileURLWithPath: support).appendingPathComponent("integrated-settings.json"), options: .atomic)
        pending = text
    }
    func toolbarAllowedItemIdentifiers(_ toolbar: NSToolbar) -> [NSToolbarItem.Identifier] { ["firmware", "library", "midi", "midiStop", "open", "bank", "clear", "clock", "latency", "accuracy", "theme"].map { NSToolbarItem.Identifier(rawValue: $0) } }
    func toolbarDefaultItemIdentifiers(_ toolbar: NSToolbar) -> [NSToolbarItem.Identifier] { toolbarAllowedItemIdentifiers(toolbar) }
    func toolbar(_ toolbar: NSToolbar, itemForItemIdentifier id: NSToolbarItem.Identifier, willBeInsertedIntoToolbar flag: Bool) -> NSToolbarItem? {
        let item = NSToolbarItem(itemIdentifier: id)
        switch id.rawValue {
        case "firmware": item.label = "Firmware"; item.view = firmware
        case "library": item.label = "Explore"; item.view = button("Library…", #selector(openBrowser))
        case "midi": item.label = "MIDI-fil"; item.view = button("Play MIDI…", #selector(playMidiFile))
        case "midiStop": item.label = "MIDI-fil"; item.view = button("Stop", #selector(stopMidiFile))
        case "open": item.label = "Own firmware"; item.view = button("Open…", #selector(openFirmware))
        case "bank": item.label = "DX7-bank"; item.view = button("Choose .syx…", #selector(openBank))
        case "clear": item.label = "DX7-bank"; item.view = button("Clear", #selector(clearBank))
        case "clock": item.label = "Speed"; item.view = clock
        case "latency": item.label = "Audio buffer"; item.view = latency
        case "accuracy": item.label = "Emulation"; item.view = accuracy
        case "theme": item.label = "Colour"; item.view = theme
        default: return nil
        }
        if let view = item.view { item.minSize = view.frame.size; item.maxSize = view.frame.size }
        return item
    }
}

/// A searchable local firmware catalogue. Screenshots are reference images, not live renders.
private final class FirmwareBrowser: NSObject, NSTableViewDataSource, NSTableViewDelegate, NSSearchFieldDelegate {
    let window: NSWindow
    var all: [[String: Any]]
    var filtered: [[String: Any]]
    let resources: String
    let table = NSTableView()
    let search = NSSearchField()
    let heading = NSTextField(labelWithString: "Choose a firmware")
    let author = NSTextField(labelWithString: "")
    let descriptionText = NSTextField(wrappingLabelWithString: "")
    let image = NSImageView()
    let hint = NSTextField(wrappingLabelWithString: "Preview image from the firmware library. It may differ from the installed version.")
    let load = NSButton(title: "Load firmware", target: nil, action: nil)
    let onlyDownloaded = NSButton(checkboxWithTitle: "Downloaded only", target: nil, action: nil)
    let update = NSButton(title: "Update", target: nil, action: nil)
    let removeButton = NSButton(title: "Remove", target: nil, action: nil)
    let licenceButton = NSButton(title: "Licence", target: nil, action: nil)
    let sourceButton = NSButton(title: "Source", target: nil, action: nil)
    var onChoose: ((String, Bool) -> Void)?
    var onClose: (() -> Void)?
    var onRemove: ((String) -> Void)?
    var canRemove: (String) -> Bool = { _ in false }
    var licence: (String) -> URL? = { _ in nil }
    let state: (String) -> Controls.PackageState
    func installed(_ id: String) -> Bool { state(id) != .missing }

    init(entries: [[String: Any]], resources: String, selectedPath: String, state: @escaping (String) -> Controls.PackageState = { _ in .downloaded }) {
        self.all = entries; self.filtered = entries; self.resources = resources; self.state = state
        self.window = NSWindow(contentRect: NSRect(x: 0, y: 0, width: 900, height: 620), styleMask: [.titled], backing: .buffered, defer: false)
        super.init()
        window.title = "Firmware Library"
        window.appearance = NSAppearance(named: .darkAqua)
        let content = window.contentView!
        content.wantsLayer = true
        content.layer?.backgroundColor = NSColor(calibratedRed: 0.075, green: 0.105, blue: 0.125, alpha: 1).cgColor
        let title = NSTextField(labelWithString: "Explore firmware"); title.font = .systemFont(ofSize: 25, weight: .bold); title.frame = NSRect(x: 24, y: 567, width: 550, height: 32); content.addSubview(title)
        let subtitle = NSTextField(labelWithString: "Search, preview and pick your next synth. Packages marked ↓ are downloaded from their source when you choose them."); subtitle.textColor = .secondaryLabelColor; subtitle.frame = NSRect(x: 25, y: 542, width: 850, height: 18); content.addSubview(subtitle)
        search.placeholderString = "Search name or author"; search.delegate = self; search.frame = NSRect(x: 24, y: 500, width: 225, height: 28); content.addSubview(search)
        onlyDownloaded.target = self; onlyDownloaded.action = #selector(filterChanged); onlyDownloaded.frame = NSRect(x: 258, y: 504, width: 130, height: 20); content.addSubview(onlyDownloaded)
        let scroll = NSScrollView(frame: NSRect(x: 24, y: 65, width: 360, height: 425)); scroll.hasVerticalScroller = true; scroll.borderType = .bezelBorder; scroll.autohidesScrollers = true
        let col = NSTableColumn(identifier: NSUserInterfaceItemIdentifier("firmware")); col.width = 340; table.addTableColumn(col); table.headerView = nil; table.rowHeight = 46; table.delegate = self; table.dataSource = self; table.target = self; table.doubleAction = #selector(selectFirmware); scroll.documentView = table; content.addSubview(scroll)
        heading.font = .systemFont(ofSize: 22, weight: .semibold); heading.frame = NSRect(x: 415, y: 495, width: 455, height: 30); heading.lineBreakMode = .byTruncatingTail; content.addSubview(heading)
        author.textColor = .secondaryLabelColor; author.frame = NSRect(x: 416, y: 470, width: 455, height: 20); author.lineBreakMode = .byTruncatingTail; content.addSubview(author)
        let backdrop = NSView(frame: NSRect(x: 415, y: 202, width: 455, height: 254)); backdrop.wantsLayer = true; backdrop.layer?.backgroundColor = NSColor(calibratedWhite: 0.075, alpha: 1).cgColor; backdrop.layer?.cornerRadius = 12; content.addSubview(backdrop)
        image.frame = NSRect(x: 522, y: 209, width: 240, height: 240); image.imageScaling = .scaleProportionallyUpOrDown; content.addSubview(image)
        descriptionText.frame = NSRect(x: 415, y: 127, width: 455, height: 65); descriptionText.maximumNumberOfLines = 4; descriptionText.lineBreakMode = .byWordWrapping; descriptionText.font = .systemFont(ofSize: 12); content.addSubview(descriptionText)
        hint.frame = NSRect(x: 415, y: 78, width: 455, height: 40); hint.font = .systemFont(ofSize: 11); hint.textColor = .secondaryLabelColor; content.addSubview(hint)
        let close = NSButton(title: "Cancel", target: self, action: #selector(cancel)); close.bezelStyle = .rounded; close.frame = NSRect(x: 650, y: 25, width: 82, height: 30); content.addSubview(close)
        for (b, x, w, action) in [(update, 24, 90, #selector(updateFirmware)), (removeButton, 118, 90, #selector(removeFirmware)), (licenceButton, 415, 100, #selector(showLicence)), (sourceButton, 519, 100, #selector(showSource))] as [(NSButton, CGFloat, CGFloat, Selector)] {
            b.target = self; b.action = action; b.bezelStyle = .rounded; b.frame = NSRect(x: x, y: 25, width: w, height: 30); b.isEnabled = false; content.addSubview(b)
        }
        load.target = self; load.action = #selector(selectFirmware); load.bezelStyle = .rounded; load.keyEquivalent = "\r"; load.frame = NSRect(x: 734, y: 25, width: 142, height: 30); load.isEnabled = false; content.addSubview(load)
        if let index = filtered.firstIndex(where: { entry in
            let id = entry["id"] as? String ?? ""
            return URL(fileURLWithPath: selectedPath).lastPathComponent == id + ".fwsc"
        }) { table.selectRowIndexes(IndexSet(integer: index), byExtendingSelection: false); table.scrollRowToVisible(index); updateDetails() }
    }
    func numberOfRows(in tableView: NSTableView) -> Int { filtered.count }
    func tableView(_ tableView: NSTableView, viewFor tableColumn: NSTableColumn?, row: Int) -> NSView? {
        let cell = NSTableCellView(frame: NSRect(x: 0, y: 0, width: tableView.bounds.width, height: 46))
        let rowState = state(filtered[row]["id"] as? String ?? "")
        let name = NSTextField(labelWithString: (filtered[row]["name"] as? String ?? "") + Controls.marker(rowState)); name.font = .systemFont(ofSize: 13, weight: .medium); name.frame = NSRect(x: 10, y: 24, width: 320, height: 18); name.lineBreakMode = .byTruncatingTail; cell.addSubview(name)
        let note = rowState == .missing ? " · ↓ downloaded when chosen" : rowState == .update ? " · ↻ new version available" : ""
        let who = NSTextField(labelWithString: (filtered[row]["author"] as? String ?? "") + note); who.font = .systemFont(ofSize: 11); who.textColor = .secondaryLabelColor; who.frame = NSRect(x: 10, y: 7, width: 320, height: 15); who.lineBreakMode = .byTruncatingTail; cell.addSubview(who); return cell
    }
    func controlTextDidChange(_ notification: Notification) { applyFilter() }
    @objc func filterChanged() { applyFilter() }
    func applyFilter(keep: String? = nil) {
        let q = search.stringValue.trimmingCharacters(in: .whitespacesAndNewlines)
        filtered = all.filter { entry in
            let id = entry["id"] as? String ?? ""
            if onlyDownloaded.state == .on && !installed(id) { return false }
            return q.isEmpty || ["name", "id", "author", "about"].contains { (entry[$0] as? String ?? "").localizedCaseInsensitiveContains(q) }
        }
        table.reloadData()
        let row = keep.flatMap { k in filtered.firstIndex { $0["id"] as? String == k } } ?? (filtered.isEmpty ? nil : 0)
        if let row = row { table.selectRowIndexes(IndexSet(integer: row), byExtendingSelection: false); table.scrollRowToVisible(row) }
        updateDetails()
    }
    /// A new catalogue (fetched while the window is open): the same filter, the same package.
    func reload(_ entries: [[String: Any]]) { let keep = selectedID; all = entries; applyFilter(keep: keep) }
    var selectedID: String? { let row = table.selectedRow; return row >= 0 && row < filtered.count ? filtered[row]["id"] as? String : nil }
    func tableViewSelectionDidChange(_ notification: Notification) { updateDetails() }
    func updateDetails() {
        let row = table.selectedRow
        guard row >= 0 && row < filtered.count else { heading.stringValue = "Choose a firmware"; author.stringValue = ""; descriptionText.stringValue = ""; image.image = nil; for b in [load, update, removeButton, licenceButton, sourceButton] { b.isEnabled = false }; return }
        let entry = filtered[row]; let id = entry["id"] as? String ?? ""
        heading.stringValue = entry["name"] as? String ?? id
        let creator = entry["author"] as? String ?? "unknown"
        let version = entry["version"] as? String ?? ""
        let license = entry["license"] as? String ?? ""
        author.stringValue = (["By \(creator)"] + (version.isEmpty ? [] : ["Version \(version)"]) + (license.isEmpty ? [] : [license])).joined(separator: " · ")
        descriptionText.stringValue = entry["about"] as? String ?? ""
        let file = URL(fileURLWithPath: resources).appendingPathComponent("previews/\(id).webp")
        let generated = URL(fileURLWithPath: resources).appendingPathComponent("previews/\(id).png")
        if entry["preview"] as? String == "boot" { image.image = NSImage(contentsOf: generated) }
        else { image.image = NSImage(contentsOf: file) ?? NSImage(contentsOf: generated) }
        if image.image == nil { hint.stringValue = "There is no preview image for this firmware yet." }
        else if entry["preview"] as? String == "boot" { hint.stringValue = "Image from the emulator's boot test after 1.5 seconds." }
        else { hint.stringValue = "Preview image from the firmware library. It may differ from the installed version." }
        let s = state(id)
        if s == .missing, let host = (entry["url"] as? String).flatMap(URL.init(string:))?.host { hint.stringValue += " It is downloaded from \(host) when you choose it." }
        if s == .update { hint.stringValue = "A new version is in the library: Update downloads it in place of yours. Its flash save starts empty; the old version's save is kept." }
        load.title = s == .missing ? "Download and load" : "Load firmware"
        load.isEnabled = true
        update.isEnabled = s == .update
        removeButton.isEnabled = canRemove(id)
        licenceButton.isEnabled = licence(id) != nil || entry["repo"] is String
        sourceButton.isEnabled = entry["repo"] is String
    }
    @objc func cancel() { window.sheetParent?.endSheet(window); onClose?() }
    @objc func selectFirmware() { choose(update: false) }
    @objc func updateFirmware() { choose(update: true) }
    func choose(update: Bool) { guard let id = selectedID else { return }; let choose = onChoose; window.sheetParent?.endSheet(window); onClose?(); choose?(id, update) }
    @objc func removeFirmware() {
        guard let id = selectedID else { return }
        let alert = NSAlert(); alert.messageText = "Remove the downloaded \(heading.stringValue)?"
        alert.informativeText = "The file is deleted from Application Support/FM1 Studio/firmwares. Its flash saves are kept, and you can download it again from the library."
        alert.addButton(withTitle: "Remove"); alert.addButton(withTitle: "Cancel")
        alert.beginSheetModal(for: window) { answer in
            guard answer == .alertFirstButtonReturn else { return }
            self.onRemove?(id); self.applyFilter(keep: id)
        }
    }
    func repo(_ id: String) -> URL? { (all.first { $0["id"] as? String == id }?["repo"] as? String).flatMap(URL.init(string:)) }
    @objc func showLicence() {
        guard let id = selectedID else { return }
        if let file = licence(id) { openText(file) } else if let repo = repo(id) { NSWorkspace.shared.open(repo) }
    }
    @objc func showSource() { if let id = selectedID, let repo = repo(id) { NSWorkspace.shared.open(repo) } }
}
private var controls: Controls?

/// A text file (licence, notices) in TextEdit, whatever app owns its extension.
private func openText(_ url: URL) {
    if let textEdit = NSWorkspace.shared.urlForApplication(withBundleIdentifier: "com.apple.TextEdit") {
        NSWorkspace.shared.open([url], withApplicationAt: textEdit, configuration: NSWorkspace.OpenConfiguration())
    } else { NSWorkspace.shared.open(url) }
}

@_cdecl("fm1_studio_attach") public func attach(_ raw: UnsafeMutableRawPointer) {
    let window = Unmanaged<NSWindow>.fromOpaque(raw).takeUnretainedValue()
    if let resources = ProcessInfo.processInfo.environment["FM1_STUDIO_RESOURCES"],
       let icon = NSImage(contentsOfFile: URL(fileURLWithPath: resources).appendingPathComponent("FM1Studio.icns").path) {
        NSApplication.shared.applicationIconImage = icon
    }
    let c = Controls(); controls = c; c.setup(window)
}
@_cdecl("fm1_studio_poll") public func poll() -> UnsafeMutablePointer<CChar>? {
    guard let c = controls else { return nil }
    if let value = c.pending { c.pending = nil; c.pendingRestart = false; return strdup(value) }
    if !c.midiRequests.isEmpty { return strdup(c.midiRequests.removeFirst()) }
    return nil
}

@_cdecl("fm1_studio_error") public func showError(_ message: UnsafePointer<CChar>) {
    let alert = NSAlert(); alert.messageText = "The MIDI file could not be played"; alert.informativeText = String(cString: message); alert.runModal()
}

@_cdecl("fm1_studio_midi_analysis") public func showMidiAnalysis(_ message: UnsafePointer<CChar>) {
    guard let data = String(cString: message).data(using: .utf8), let value = (try? JSONSerialization.jsonObject(with: data)) as? [String: Any] else { return }
    controls?.showMidiAnalysis(value)
}

// minifb's macOS coordinates derive content height from the frame's style, which does not
// account for an attached toolbar. Ask the actual panel view instead.
@_cdecl("fm1_studio_mouse") public func mouse(_ x: UnsafeMutablePointer<Float>, _ y: UnsafeMutablePointer<Float>) -> Int32 {
    guard let window = controls?.window, let view = window.contentView else { return 0 }
    let point = view.convert(window.mouseLocationOutsideOfEventStream, from: nil)
    let bounds = view.bounds
    guard bounds.width > 0, bounds.height > 0, bounds.contains(point) else { return 0 }
    x.pointee = Float((point.x - bounds.minX) * 1280 / bounds.width)
    let fromTop = view.isFlipped ? point.y - bounds.minY : bounds.maxY - point.y
    y.pointee = Float(fromTop * 820 / bounds.height)
    return 1
}

#if FM1_STUDIO_SELF_TEST
func runControlsSelfTest() {
    _ = NSApplication.shared
    let testControls = Controls()
    testControls.theme.addItems(withTitles: testControls.themes.map { $0.0 })
    testControls.theme.selectItem(at: 0)
    testControls.fw = "/tmp/example.fwsc"
    testControls.publish("theme")
    testControls.publish("latency")
    let live = try! JSONSerialization.jsonObject(with: Data(testControls.pending!.utf8)) as! [String: Any]
    precondition(live["kind"] as? String == "live")
    testControls.publish("restart")
    testControls.publish("theme")
    let restart = try! JSONSerialization.jsonObject(with: Data(testControls.pending!.utf8)) as! [String: Any]
    precondition(restart["kind"] as? String == "restart")
    testControls.enqueueMidi(["kind": "midi_start", "path": "/tmp/test.mid", "channel": 1])
    testControls.enqueueMidi(["kind": "midi_stop"])
    precondition(testControls.midiRequests.count == 2)
    let start = try! JSONSerialization.jsonObject(with: Data(testControls.midiRequests[0].utf8)) as! [String: Any]
    let stop = try! JSONSerialization.jsonObject(with: Data(testControls.midiRequests[1].utf8)) as! [String: Any]
    precondition(start["kind"] as? String == "midi_start" && stop["kind"] as? String == "midi_stop")
    let fixtures: [[String: Any]] = [
        ["id": "felucca", "name": "Felucca", "author": "hugelton", "about": "FM synth"],
        ["id": "sloop", "name": "SLOOP", "author": "isod89", "about": "Synth"]
    ]
    let browser = FirmwareBrowser(entries: fixtures, resources: ProcessInfo.processInfo.environment["FM1_TEST_RESOURCES"]!, selectedPath: "/tmp/felucca.fwsc")
    precondition(browser.table.numberOfRows == 2)
    browser.search.stringValue = "isod89"
    browser.controlTextDidChange(Notification(name: NSControl.textDidChangeNotification))
    precondition(browser.filtered.count == 1 && browser.filtered[0]["id"] as? String == "sloop")
    browser.search.stringValue = "felucca"
    browser.controlTextDidChange(Notification(name: NSControl.textDidChangeNotification))
    precondition(browser.image.image != nil)
    browser.search.stringValue = ""
    browser.controlTextDidChange(Notification(name: NSControl.textDidChangeNotification))
    let catalogPath = ProcessInfo.processInfo.environment["FM1_TEST_CATALOG"]
    let catalogData = catalogPath.flatMap { try? Data(contentsOf: URL(fileURLWithPath: $0)) }
    let catalog = catalogData.flatMap { (try? JSONSerialization.jsonObject(with: $0)) as? [[String: Any]] }
    if let entry = catalog?.first(where: { $0["preview"] as? String == "boot" }), let id = entry["id"] as? String {
        let bootPreview = FirmwareBrowser(entries: [entry], resources: ProcessInfo.processInfo.environment["FM1_TEST_RESOURCES"]!, selectedPath: "/tmp/\(id).fwsc")
        precondition(bootPreview.image.image != nil && bootPreview.hint.stringValue.contains("boot test"))
    }
    let previewBrowser = catalog.map { FirmwareBrowser(entries: $0, resources: ProcessInfo.processInfo.environment["FM1_TEST_RESOURCES"]!, selectedPath: "/tmp/felucca.fwsc") } ?? browser
    if let output = ProcessInfo.processInfo.environment["FM1_TEST_SCREENSHOT"], let view = previewBrowser.window.contentView, let rep = view.bitmapImageRepForCachingDisplay(in: view.bounds) {
        view.layoutSubtreeIfNeeded()
        view.cacheDisplay(in: view.bounds, to: rep)
        try! rep.representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: output))
    }
    let dupes: [[String: Any]] = [["id": "a", "name": "Felucca", "author": "hugelton", "version": "1.0"], ["id": "b", "name": "Felucca", "author": "hugelton", "version": "2.0"], ["id": "c", "name": "Felucca", "author": "x"], ["id": "d", "name": "Wild"]]
    let unique = Controls.uniqueTitles(dupes)
    precondition(Set(unique).count == unique.count && unique[3] == "Wild" && unique[2] == "Felucca (x)", "\(unique)")
    if let catalogPath = ProcessInfo.processInfo.environment["FM1_TEST_DOWNLOAD"], let data = try? Data(contentsOf: URL(fileURLWithPath: catalogPath)), let entries = (try? JSONSerialization.jsonObject(with: data)) as? [[String: Any]], let entry = entries.first(where: { $0["id"] as? String != "mvave-v15" }), let id = entry["id"] as? String {
        // a real download into a temporary support folder, and one with a wrong checksum refused
        let dir = FileManager.default.temporaryDirectory.appendingPathComponent("fm1-download-test-\(getpid())")
        let c = Controls(); c.supportOverride = dir.path; c.names = [entry, entry.merging(["id": "wrong", "sha256": String(repeating: "0", count: 64)]) { $1 }]; c.quietFailures = true
        var results: [Bool] = []
        c.ensure(id) { results.append($0); c.ensure("wrong") { results.append($0) } }
        let until = Date().addingTimeInterval(60)
        while results.count < 2 && Date() < until { RunLoop.main.run(until: Date().addingTimeInterval(0.1)) }
        precondition(results == [true, false], "download results \(results)")
        precondition(c.isInstalled(id) && !c.isInstalled("wrong"))
        precondition(c.state(id) == .downloaded)
        // a newer version in the catalogue: the download is marked for update, then removed
        c.names[0]["sha256"] = String(repeating: "1", count: 64); c.hashes = [:]
        precondition(c.state(id) == .update)
        c.fw = "/elsewhere.fwsc"; c.remove(id)
        precondition(c.state(id) == .missing)
        try? FileManager.default.removeItem(at: dir)
        print("Download with checksum, and refusal of a wrong one, OK")
    }
    // the catalogue check: a real one passes; too short, a bad hash or an unsafe id does not
    if let path = ProcessInfo.processInfo.environment["FM1_TEST_CATALOG"], let data = try? Data(contentsOf: URL(fileURLWithPath: path)), let good = Controls.parseCatalogue(data) {
        func json(_ v: Any) -> Data { try! JSONSerialization.data(withJSONObject: v) }
        precondition(Controls.parseCatalogue(json(Array(good.prefix(10)))) == nil)
        var bad = good; bad[1]["sha256"] = "x"; precondition(Controls.parseCatalogue(json(bad)) == nil)
        bad = good; bad[1]["id"] = "../x"; precondition(Controls.parseCatalogue(json(bad)) == nil)
        bad = good; bad[1]["url"] = "http://example.com/a.fwsc"; precondition(Controls.parseCatalogue(json(bad)) == nil)
        print("Catalogue check OK")
    }
    print("Live changes and restart coalescing OK")
    print("Firmware search, selection and preview OK")
}
#endif
