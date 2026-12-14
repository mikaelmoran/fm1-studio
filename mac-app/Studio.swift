import AppKit

struct FirmwareEntry: Decodable {
    let id: String
    let name: String
    let author: String
}

final class Studio: NSObject, NSApplicationDelegate, NSWindowDelegate {
    var window: NSWindow!
    var child: Process?
    let defaults = UserDefaults.standard
    let firmware = NSPopUpButton()
    var library: [FirmwareEntry] = []
    let bank = NSTextField(labelWithString: "Ingen DX7-bank vald")
    let status = NSTextField(wrappingLabelWithString: "Redo att spela")
    let clock = NSPopUpButton()
    let latency = NSPopUpButton()
    let accuracy = NSPopUpButton()
    let start = NSButton(title: "Starta FM-1", target: nil, action: nil)
    var fwURL: URL!
    var bankURL: URL?
    var support: URL!

    func applicationDidFinishLaunching(_ notification: Notification) {
        support = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0].appendingPathComponent("FM1 Studio", isDirectory: true)
        try? FileManager.default.createDirectory(at: support, withIntermediateDirectories: true)
        let bundled = Bundle.main.resourceURL!.appendingPathComponent("mvave-v15.fwsc")
        if let path = defaults.string(forKey: "firmware"), FileManager.default.isReadableFile(atPath: path) { fwURL = URL(fileURLWithPath: path) } else { fwURL = bundled }
        if let path = defaults.string(forKey: "bank"), FileManager.default.isReadableFile(atPath: path) { bankURL = URL(fileURLWithPath: path) }
        if let data = try? Data(contentsOf: Bundle.main.resourceURL!.appendingPathComponent("library.json")) { library = (try? JSONDecoder().decode([FirmwareEntry].self, from: data)) ?? [] }
        for entry in library {
            firmware.addItem(withTitle: entry.name + (entry.author.isEmpty ? "" : " · " + entry.author))
            firmware.lastItem?.representedObject = entry.id
        }
        firmware.addItem(withTitle: "Egen firmwarefil")
        firmware.lastItem?.representedObject = "custom"
        firmware.target = self; firmware.action = #selector(selectFirmware)
        window = NSWindow(contentRect: NSRect(x: 0, y: 0, width: 610, height: 660), styleMask: [.titled, .closable, .miniaturizable], backing: .buffered, defer: false)
        window.title = "FM1 Studio"
        window.delegate = self
        window.center()
        let menu = NSMenu(); let appItem = NSMenuItem(); menu.addItem(appItem)
        let appMenu = NSMenu(); appMenu.addItem(withTitle: "Avsluta FM1 Studio", action: #selector(NSApplication.terminate(_:)), keyEquivalent: "q"); appItem.submenu = appMenu; NSApp.mainMenu = menu
        let root = NSStackView(); root.orientation = .vertical; root.alignment = .leading; root.spacing = 14
        root.translatesAutoresizingMaskIntoConstraints = false
        let title = NSTextField(labelWithString: "FM1 Studio"); title.font = .systemFont(ofSize: 28, weight: .bold)
        let subtitle = NSTextField(wrappingLabelWithString: "Din fristående FM-1 på Mac. Välj ljud och starta synten."); subtitle.textColor = .secondaryLabelColor
        func heading(_ s: String) -> NSTextField { let x = NSTextField(labelWithString: s); x.font = .systemFont(ofSize: 13, weight: .semibold); return x }
        func button(_ title: String, _ action: Selector) -> NSButton { let b = NSButton(title: title, target: self, action: action); b.bezelStyle = .rounded; return b }
        func row(_ views: [NSView]) -> NSStackView { let r = NSStackView(views: views); r.orientation = .horizontal; r.alignment = .centerY; r.spacing = 10; return r }
        firmware.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
        bank.lineBreakMode = .byTruncatingMiddle; bank.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
        clock.addItems(withTitles: ["240 MHz – originalhastighet", "160 MHz", "100 MHz – lättare"])
        clock.selectItem(at: max(0, min(2, defaults.integer(forKey: "clock"))))
        latency.addItems(withTitles: ["25 ms – balanserad", "12 ms – snabb", "50 ms – extra stabil"])
        latency.selectItem(at: max(0, min(2, defaults.integer(forKey: "latency"))))
        accuracy.addItems(withTitles: ["Snabb emulering – rekommenderad", "Noggrann timing – experimentell, kan hacka"])
        accuracy.selectItem(at: max(0, min(1, defaults.integer(forKey: "accuracy"))))
        start.target = self; start.action = #selector(play); start.bezelStyle = .rounded; start.keyEquivalent = "\r"
        status.textColor = .secondaryLabelColor
        let guide = NSTextField(wrappingLabelWithString: "SPELA\nA W S E D F T G Y H U J K spelar toner. Z/X byter oktav.\nF1 visar hjälp på panelen • F3 spelar in WAV • Esc stänger synten.\nMIDI-keyboard ansluts automatiskt. V15 använder MIDI-kanal 2.")
        guide.font = .systemFont(ofSize: 12); guide.textColor = .secondaryLabelColor
        let divider = NSBox(); divider.boxType = .separator
        for view in [title, subtitle, heading("FIRMWARE · VÄLJ I BIBLIOTEKET"), row([firmware, button("Öppna fil…", #selector(chooseFirmware))]), heading("DX7-LJUDBANK · VALFRITT"), row([bank, button("Välj .syx…", #selector(chooseBank)), button("Rensa", #selector(clearBank))]), heading("PRESTANDA OCH LJUD"), row([clock, latency]), accuracy, row([start, status]), divider, guide] as [NSView] { root.addArrangedSubview(view) }
        window.contentView!.addSubview(root)
        NSLayoutConstraint.activate([root.leadingAnchor.constraint(equalTo: window.contentView!.leadingAnchor, constant: 28), root.trailingAnchor.constraint(equalTo: window.contentView!.trailingAnchor, constant: -28), root.topAnchor.constraint(equalTo: window.contentView!.topAnchor, constant: 24)])
        firmware.widthAnchor.constraint(equalToConstant: 275).isActive = true
        bank.widthAnchor.constraint(equalToConstant: 275).isActive = true
        refresh(); window.makeKeyAndOrderFront(nil); NSApp.activate(ignoringOtherApps: true)
    }
    func urlForFirmware(_ id: String) -> URL { let root = Bundle.main.resourceURL!; return id == "mvave-v15" ? root.appendingPathComponent("mvave-v15.fwsc") : root.appendingPathComponent("firmwares/\(id).fwsc") }
    func refresh() {
        let id = library.first { urlForFirmware($0.id).standardizedFileURL == fwURL.standardizedFileURL }?.id ?? "custom"
        if let index = firmware.itemArray.firstIndex(where: { ($0.representedObject as? String) == id }) { firmware.selectItem(at: index) }
        if id == "custom" { firmware.lastItem?.title = "Egen: " + fwURL.lastPathComponent }
        bank.stringValue = bankURL?.lastPathComponent ?? "Ingen DX7-bank vald"
    }
    @objc func selectFirmware() {
        guard let id = firmware.selectedItem?.representedObject as? String else { return }
        if id == "custom" { chooseFirmware(); return }
        fwURL = urlForFirmware(id); defaults.set(fwURL.path, forKey: "firmware"); refresh()
    }
    func pick(_ ext: String) -> URL? { let p = NSOpenPanel(); p.allowedFileTypes = [ext]; p.allowsMultipleSelection = false; return p.runModal() == .OK ? p.url : nil }
    @objc func chooseFirmware() { if let url = pick("fwsc") { fwURL = url; defaults.set(url.path, forKey: "firmware") }; refresh() }
    @objc func resetFirmware() { fwURL = Bundle.main.resourceURL!.appendingPathComponent("mvave-v15.fwsc"); defaults.removeObject(forKey: "firmware"); refresh() }
    @objc func chooseBank() { if let url = pick("syx") { bankURL = url; defaults.set(url.path, forKey: "bank"); refresh() } }
    @objc func clearBank() { bankURL = nil; defaults.removeObject(forKey: "bank"); refresh() }
    @objc func play() {
        guard child == nil else { return }
        guard FileManager.default.isReadableFile(atPath: fwURL.path) else { status.stringValue = "Kunde inte läsa firmwarefilen."; return }
        defaults.set(clock.indexOfSelectedItem, forKey: "clock"); defaults.set(latency.indexOfSelectedItem, forKey: "latency"); defaults.set(accuracy.indexOfSelectedItem, forKey: "accuracy")
        // Stable, separate save per firmware file contents, including distinct versions with the same name.
        guard let data = try? Data(contentsOf: fwURL) else { status.stringValue = "Kunde inte läsa firmwarefilen."; return }
        var hash: UInt64 = 14695981039346656037
        for byte in data { hash = (hash ^ UInt64(byte)) &* 1099511628211 }
        if let url = bankURL {
            guard let bankData = try? Data(contentsOf: url) else { status.stringValue = "Kunde inte läsa DX7-banken."; return }
            hash = (hash ^ 0xff) &* 1099511628211
            for byte in bankData { hash = (hash ^ UInt64(byte)) &* 1099511628211 }
        }
        let save = support.appendingPathComponent(String(hash, radix: 16) + ".flash")
        let bundled = Bundle.main.resourceURL!.appendingPathComponent("mvave-v15.fwsc")
        let previousSave = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0].appendingPathComponent("FM1 Mac/v15-flash.bin")
        if bankURL == nil && fwURL.standardizedFileURL == bundled.standardizedFileURL && !FileManager.default.fileExists(atPath: save.path) && FileManager.default.fileExists(atPath: previousSave.path) {
            do { try FileManager.default.copyItem(at: previousSave, to: save) }
            catch { status.stringValue = "Kunde inte kopiera tidigare sparfil: \(error.localizedDescription)"; return }
        }
        let p = Process(); p.executableURL = Bundle.main.resourceURL!.appendingPathComponent("fm1-live")
        p.currentDirectoryURL = support
        var environment = ProcessInfo.processInfo.environment; environment["FM1_STUDIO_MANAGED"] = "1"
        if accuracy.indexOfSelectedItem == 1 { environment["FM1_STRICT"] = "1" } else { environment.removeValue(forKey: "FM1_STRICT") }
        p.environment = environment
        p.arguments = ["--fwsc", fwURL.path, "--mhz", ["240", "160", "100"][clock.indexOfSelectedItem], "--latency", ["25", "12", "50"][latency.indexOfSelectedItem], "--flash", save.path]
        if let url = bankURL { p.arguments! += ["--syx", url.path] }
        let log = support.appendingPathComponent("senaste-korning.log")
        FileManager.default.createFile(atPath: log.path, contents: nil)
        if let f = try? FileHandle(forWritingTo: log) { try? f.truncate(atOffset: 0); p.standardOutput = f; p.standardError = f }
        p.terminationHandler = { [weak self] process in DispatchQueue.main.async { guard let self = self else { return }; self.child = nil; self.start.isEnabled = true; self.status.stringValue = process.terminationStatus == 0 ? "Synten stängd. Sparat." : "Synten avslutades med fel. Se senaste-korning.log." } }
        do { try p.run(); child = p; start.isEnabled = false; status.stringValue = "Synten körs – stäng dess fönster för att spara." } catch { status.stringValue = "Kunde inte starta: \(error.localizedDescription)" }
    }
    func applicationShouldTerminate(_ sender: NSApplication) -> NSApplication.TerminateReply {
        if child != nil { let a = NSAlert(); a.messageText = "Synten körs fortfarande"; a.informativeText = "Stäng först syntens fönster så att dina ljud och inställningar sparas."; a.runModal(); return .terminateCancel }
        return .terminateNow
    }
    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool { child == nil }
    func windowShouldClose(_ sender: NSWindow) -> Bool {
        if child != nil { let a = NSAlert(); a.messageText = "Synten körs fortfarande"; a.informativeText = "Stäng först syntens fönster så att dina ljud och inställningar sparas."; a.runModal(); return false }
        return true
    }
}
let app = NSApplication.shared
let delegate = Studio(); app.delegate = delegate; app.setActivationPolicy(.regular); app.run()
