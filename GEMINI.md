# Gemini Learnings

This file contains learnings for the Gemini assistant based on user interactions.

*   Always check `README.md` and `REPO_LLM.md` for project-specific information and update them as I learn more.
*   The user prefers to work with `swift build` and avoid `.xcodeproj` files.
*   Be proactive in creating and updating documentation (`README.md`, etc.).
*   The user is focused on the build process and making it work in a command-line environment.
*   **Bundling**: The app is bundled into a DMG using `hdiutil` and `PyInstaller`.
*   **Security & Networking**:
    *   **App Translocation**: The app MUST be moved to `/Applications` (or out of the DMG) to avoid "Connection Refused" errors caused by macOS App Translocation security isolation.
    *   **Entitlements**: `com.apple.security.network.server` and `client` entitlements are required for the sandboxed app to bind to ports.
    *   **Binding**: The backend must bind to `0.0.0.0` to be accessible in some sandbox contexts, though `127.0.0.1` should work if entitlements are correct.
*   **Debugging**: Backend logs are written to `$TMPDIR/malax-py-debug.log`.
