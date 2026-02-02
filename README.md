# malax-py

A macOS menu bar application for local text generation using AI.

## Vision and Mission

**Vision:** To provide a seamless and private AI assistant experience on macOS.

**Mission:** To build a lightweight and efficient application that leverages local hardware for AI tasks, ensuring privacy and speed.

## Installation

This application is designed to run on Apple Silicon Macs.

**Requirements:**

*   A Mac with Apple Silicon.
*   macOS 11.0 or newer.

**Installation from source:**

1.  **Clone the repository:**
    ```bash
    git clone <repository-url>
    cd malax-py
    ```

2.  **Build and Bundle the Application:**
    This script will build both the backend and frontend, and package them into a DMG.
    ```bash
    ./scripts/bundle_app.sh
    ```
    
    The final disk image will be located at `./malax-py.dmg`.

3.  **Install:**
    Open `malax-py.dmg` and drag `malax-py` to your Applications folder.

    > **Important:** You **MUST** drag the application to your Applications folder (or another local folder) before running it. Running directly from the DMG window may cause connection issues due to macOS security features (App Translocation).

## Troubleshooting

If the application starts but the backend seems unconnected:

1.  **Check Location**: Ensure the app is NOT running from the DMG volume. Move it to `/Applications`.
2.  **Check Logs**: Startup logs are written to a temporary file. You can view them by running:
    ```bash
    cat $TMPDIR/malax-py-debug.log
    ```
3.  **Manual Health Check**:
    ```bash
    curl http://127.0.0.1:3333/health
    ```

## For Developers

### Requirements

*   Xcode Command Line Tools
*   Python 3.12+
*   Swift 6+

### Running in Development

To run the application in a development environment, follow these steps:

1.  **Set up the backend environment:**
    ```bash
    cd backend
    python3 -m venv .venv
    source .venv/bin/activate
    pip install -r requirements.txt
    ```

2.  **Run the application:**
    You can run the frontend using `swift run`. It will attempt to look for the bundled backend first, and if not found, it will fallback to executing `python3 backend/main.py`.
    
    ```bash
    swift run
    ```

### Building the Application

To build the application for distribution:

```bash
./scripts/bundle_app.sh
```

This script handles:
1. Building the backend with PyInstaller.
2. Building the frontend with Swift.
3. Creating the `.app` bundle structure.
4. Packaging it into a `.dmg`.

## Welcome!

We welcome contributions to malax-py. Feel free to open issues and pull requests.

**Current Contributors:**

*   maanas
