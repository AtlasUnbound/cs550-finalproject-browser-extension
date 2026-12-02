# Privacy Policy for PrintShield: Digital Fingerprint Visualizer & Mitigator

Last updated: 2026-12-02

## Overview

**PrintShield: Digital Fingerprint Visualizer & Mitigator** ("PrintShield") is an educational browser extension designed to help you see when websites check browser fingerprinting details, understand what those details reveal, and enable local privacy protections.

## Data Collection and Off-Device Transmission

PrintShield does **not** collect, transmit, sell, or share any personal data, browsing history, or website content off your device.

- **No external servers or network requests:** PrintShield operates entirely locally within your browser and never sends data to any developer or third-party server.
- **No third-party services, analytics, or cookies:** PrintShield does not use cookies, telemetry, crash reporting, or third-party analytics SDKs.
- **No cloud sync (`chrome.storage.sync`):** PrintShield does not sync any settings or data to Google's servers.

## How Data Is Stored Locally

All data used by PrintShield stays strictly on your device:

1. **Protection Toggle Preferences & Local Interaction Log (`chrome.storage.local`):** Your chosen mitigation switches (for example, Canvas, WebGL, Audio, Fonts, User-Agent, HTTP Headers, Screen, Timezone, Battery, Network, and Devices) and local study interaction timestamps are stored on your device so your preferences persist across browser restarts.
2. **Temporary Per-Tab Detection Counts (`chrome.storage.session`):** Live counts of which fingerprinting techniques a webpage checked are held temporarily in browser session memory to display in the extension popup. These counts are automatically cleared when a tab navigates to a new page, when the tab closes, or when the browser restarts.

## Data Retention and Deletion

- Session detection counts are automatically deleted when you navigate away, close a tab, or close your browser.
- You can reset your protection preferences at any time using **Turn all off** in the PrintShield popup, or delete all locally stored extension data by uninstalling PrintShield from `chrome://extensions`.

## Changes to This Policy

If PrintShield's data practices ever change, this Privacy Policy will be updated at this repository URL before any new version is released.

## Contact

If you have questions about this Privacy Policy, please open an issue at:
https://github.com/AtlasUnbound/cs550-finalproject-browser-extension/issues

Or contact the developer at: [INSERT_CONTACT_EMAIL]
