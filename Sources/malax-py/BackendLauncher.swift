import Foundation

class BackendLauncher {
    static func start() {
        let task = Process()
        task.executableURL = URL(fileURLWithPath: "/usr/bin/python3")
        task.arguments = ["backend/main.py"]
        task.currentDirectoryURL = URL(fileURLWithPath: FileManager.default.currentDirectoryPath)

        try? task.run()
    }
}

