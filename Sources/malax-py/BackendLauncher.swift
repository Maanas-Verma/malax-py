import Foundation

@MainActor
class BackendLauncher {
    static var backendProcess: Process?

    static func log(_ message: String) {
        let logFileURL = FileManager.default.temporaryDirectory.appendingPathComponent("malax-py-debug.log")
        let entry = "\(Date()): \(message)\n"
        try? entry.write(to: logFileURL, atomically: true, encoding: .utf8)
        // Also print for local debug
        print(message)
    }

    static func start() {
        let task = Process()
        
        log("BackendLauncher: Starting...")
        
        // 1. Try to find the bundled backend executable
        if let bundledBackendURL = Bundle.main.url(forResource: "backend", withExtension: nil) {
            log("Found bundled backend at: \(bundledBackendURL.path)")
            task.executableURL = bundledBackendURL
        } 
        // 2. Fallback for development (swift run)
        else {
            log("Bundled backend not found. Falling back to python3.")
            task.executableURL = URL(fileURLWithPath: "/usr/bin/python3")
            task.arguments = ["backend/main.py"]
            task.currentDirectoryURL = URL(fileURLWithPath: FileManager.default.currentDirectoryPath)
        }

        // Redirect stdout and stderr to the log function
        let outputPipe = Pipe()
        let errorPipe = Pipe()
        task.standardOutput = outputPipe
        task.standardError = errorPipe

        outputPipe.fileHandleForReading.readabilityHandler = { handle in
            let data = handle.availableData
            if let string = String(data: data, encoding: .utf8), !string.isEmpty {
                Task { @MainActor in
                    log("[Backend output]: \(string)")
                }
            }
        }

        errorPipe.fileHandleForReading.readabilityHandler = { handle in
            let data = handle.availableData
            if let string = String(data: data, encoding: .utf8), !string.isEmpty {
                Task { @MainActor in
                    log("[Backend error]: \(string)")
                }
            }
        }

        backendProcess = task
        
        do {
            try task.run()
            log("Backend process started with PID: \(task.processIdentifier)")
        } catch {
            log("Failed to start backend: \(error)")
        }
    }

    static func stop() {
        log("Stopping backend process...")
        backendProcess?.terminate()
        backendProcess = nil
    }
}

