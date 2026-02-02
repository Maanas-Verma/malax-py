import Cocoa

class AppDelegate: NSObject, NSApplicationDelegate {
    var statusBarController: StatusBarController?

    func applicationDidFinishLaunching(_ notification: Notification) {
        statusBarController = StatusBarController()
        BackendLauncher.start()
    }

    func applicationWillTerminate(_ notification: Notification) {
        BackendLauncher.stop()
    }
}
