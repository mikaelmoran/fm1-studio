import AppKit

final class Launcher: NSObject, NSApplicationDelegate {
    var child: Process?
    func applicationDidFinishLaunching(_ notification: Notification) {
        let fm = FileManager.default
        let root = Bundle.main.resourceURL!
        let support = fm.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0].appendingPathComponent("FM1 Studio", isDirectory: true)
        do {
            try fm.createDirectory(at: support, withIntermediateDirectories: true)
            let settings = support.appendingPathComponent("integrated-settings.json")
            let data = try? Data(contentsOf: settings)
            let config = data.flatMap { (try? JSONSerialization.jsonObject(with: $0)) as? [String: Any] } ?? [:]
            let defaultFW = root.appendingPathComponent("mvave-v15.fwsc").path
            let savedFW = config["firmware"] as? String ?? defaultFW
            let previous = URL(fileURLWithPath: savedFW)
            let bundled = savedFW.contains(".app/Contents/Resources/firmwares/") ? support.appendingPathComponent("firmwares").appendingPathComponent(previous.lastPathComponent).path : (savedFW.hasSuffix(".app/Contents/Resources/mvave-v15.fwsc") ? defaultFW : savedFW)
            let fw = fm.isReadableFile(atPath: bundled) ? bundled : (fm.isReadableFile(atPath: savedFW) ? savedFW : defaultFW)
            let savedBank = config["bank"] as? String ?? ""
            let bank = fm.isReadableFile(atPath: savedBank) ? savedBank : ""
            var hash: UInt64 = 14695981039346656037
            for byte in try Data(contentsOf: URL(fileURLWithPath: fw)) { hash = (hash ^ UInt64(byte)) &* 1099511628211 }
            if !bank.isEmpty { hash = (hash ^ 255) &* 1099511628211; for byte in try Data(contentsOf: URL(fileURLWithPath: bank)) { hash = (hash ^ UInt64(byte)) &* 1099511628211 } }
            let save = support.appendingPathComponent(String(hash, radix: 16) + ".flash")
            let oldSave = fm.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0].appendingPathComponent("FM1 Mac/v15-flash.bin")
            if fw == defaultFW && bank.isEmpty && !fm.fileExists(atPath: save.path) && fm.fileExists(atPath: oldSave.path) { try fm.copyItem(at: oldSave, to: save) }
            let p = Process(); p.executableURL = root.appendingPathComponent("fm1-live"); p.currentDirectoryURL = support
            let themeNames = ["studio", "default", "cool-gray", "black", "orange", "black-green", "purple", "white-blue", "navy", "brown", "green"]
            let savedTheme = config["theme"] as? String ?? "studio"
            let theme = themeNames.contains(savedTheme) ? savedTheme : "studio"
            p.arguments = ["--fwsc", fw, "--mhz", config["mhz"] as? String ?? "240", "--latency", config["latency"] as? String ?? "12", "--flash", save.path, "--theme", theme]
            if !bank.isEmpty { p.arguments! += ["--syx", bank] }
            var env = ProcessInfo.processInfo.environment
            env["FM1_STUDIO_BRIDGE"] = root.appendingPathComponent("WindowControls.dylib").path
            env["FM1_STUDIO_RESOURCES"] = root.path; env["FM1_STUDIO_SUPPORT"] = support.path; env["FM1_STUDIO_MANAGED"] = "1"
            // (1.0 ran library firmware from inside the app: the controls download it and start it again)
            if savedFW.contains(".app/Contents/Resources/firmwares/") && fw == defaultFW { env["FM1_STUDIO_WANT"] = previous.deletingPathExtension().lastPathComponent }
            if config["strict"] as? Bool == true { env["FM1_STRICT"] = "1" } else { env.removeValue(forKey: "FM1_STRICT") }
            p.environment = env
            let log = support.appendingPathComponent("senaste-korning.log")
            fm.createFile(atPath: log.path, contents: nil)
            if let file = try? FileHandle(forWritingTo: log) { try? file.truncate(atOffset: 0); p.standardOutput = file; p.standardError = file }
            p.terminationHandler = { process in DispatchQueue.main.async {
                if process.terminationStatus != 0 { let alert = NSAlert(); alert.messageText = "The FM-1 could not run"; alert.informativeText = "See senaste-korning.log in Application Support/FM1 Studio."; alert.runModal() }
                NSApp.terminate(nil)
            } }
            try p.run(); child = p
        } catch { let alert = NSAlert(); alert.messageText = "The FM-1 could not start"; alert.informativeText = error.localizedDescription; alert.runModal(); NSApp.terminate(nil) }
    }
}
let app = NSApplication.shared; let delegate = Launcher(); app.delegate = delegate; app.setActivationPolicy(.accessory); app.run()
