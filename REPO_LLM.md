# Repository Learnings: malax-py

This file contains specific information about the `malax-py` repository.

## Project Architecture

*   **Type**: macOS menu bar application.
*   **Frontend**: Swift 5, SwiftUI. Requires macOS 11.0+.
*   **Backend**: Python, FastAPI.
*   **AI Model**: Uses Apple's MLX framework to run a local language model. The default model is `mlx-community/parakeet-tdt-0.6b-v2`.

## Build Process

*   **Bundling**: The primary build release artifact is a `.dmg` file created via `scripts/bundle_app.sh`.
    *   This script handles building the backend (PyInstaller), frontend (Swift), signing with `Entitlements.plist`, and creating the DMG.
*   **Frontend**: Can be built using `swift build` after specifying `platforms: [.macOS(.v11)]` in `Package.swift`.
*   **Backend**: Built into a standalone executable using `scripts/build_backend.sh` (PyInstaller), which is then bundled into the app resources.

## Development

*   **Backend Server**: Run `python backend/main.py` or rely on validity of `BackendLauncher` fallback.
*   **Backend Endpoints**:
    *   `GET /health`: Returns the status of the server.
    *   `POST /generate`: Takes a `prompt` and returns a generated text.
    *   `GET /models`: Returns a list of models from the `mlx-community` on Hugging Face.
*   **Frontend**: Run with `swift run`.

## Notes

*   The project uses a unified bundling script `scripts/bundle_app.sh` to generate the final DMG.
*   The backend process is managed by the Swift app (`BackendLauncher`), running as a subprocess.
*   **Connectivity**: The backend binds to `0.0.0.0:3333` to insure connectivity. The Swift app expects to find it on localhost. Debug logs are available in `$TMPDIR`.
