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

2.  **Build the backend:**
    This script will create a standalone executable for the Python backend.
    ```bash
    bash scripts/build_backend.sh
    ```

3.  **Build the frontend:**
    This will create the macOS application.
    ```bash
    swift build -c release
    ```
    The executable will be located at `.build/release/malax-py`.

4.  **Run the application:**
    First, start the backend:
    ```bash
    ./.build/release/backend
    ```
    Then, in another terminal, run the frontend:
    ```bash
    ./.build/release/malax-py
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

2.  **Start the backend server:**
    ```bash
    python main.py &
    ```

3.  **Run the frontend application:**
    In the root of the project, run:
    ```bash
    swift run
    ```

### Building the Application

To build the application for distribution:

1.  **Build the backend:**
    ```bash
    bash scripts/build_backend.sh
    ```

2.  **Build the frontend:**
    ```bash
    swift build -c release
    ```

The final executables for the backend and frontend will be in the `.build/release` directory.

## Welcome!

We welcome contributions to malax-py. Feel free to open issues and pull requests.

**Current Contributors:**

*   maanas
