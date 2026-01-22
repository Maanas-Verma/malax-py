# Repository Learnings: malax-py

This file contains specific information about the `malax-py` repository.

## Project Architecture

*   **Type**: macOS menu bar application.
*   **Frontend**: Swift 5, SwiftUI. Requires macOS 11.0+.
*   **Backend**: Python, FastAPI.
*   **AI Model**: Uses Apple's MLX framework to run a local language model. The default model is `mlx-community/parakeet-tdt-0.6b-v2`.

## Build Process

*   **Frontend**: Can be built using `swift build` after specifying `platforms: [.macOS(.v11)]` in `Package.swift`. The final executable is in `.build/debug/` or `.build/release/`.
*   **Backend**: Can be built into a standalone executable using `scripts/build_backend.sh`, which uses PyInstaller.

## Development

*   **Backend Server**: Run `python backend/main.py`. The server starts on `http://127.0.0.1:3333`.
*   **Backend Endpoints**:
    *   `GET /health`: Returns the status of the server.
    *   `POST /generate`: Takes a `prompt` and returns a generated text.
    *   `GET /models`: Returns a list of models from the `mlx-community` on Hugging Face.
*   **Frontend**: Run with `swift run`.

## Notes

*   The project contains some outdated scripts (`run_dev.sh`, `build_backend.sh`) that refer to a non-existent Xcode project in an `app` directory. The primary way to build and run is via Swift Package Manager and manual Python execution.
