import Cocoa

class StatusBarController {
    private var statusItem: NSStatusItem

    init() {
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)

        if let button = statusItem.button {
            button.image = NSImage(systemSymbolName: "bolt.fill", accessibilityDescription: nil)
        }

        let menu = NSMenu()
        menu.addItem(NSMenuItem(title: "Ping Backend", action: #selector(ping), keyEquivalent: "p"))
        menu.addItem(NSMenuItem.separator())
        menu.addItem(NSMenuItem(title: "Quit", action: #selector(quit), keyEquivalent: "q"))
        statusItem.menu = menu
    }

    @objc func ping() {
        print("Ping backend here")
    }

    @objc func quit() {
        NSApp.terminate(nil)
    }
}
