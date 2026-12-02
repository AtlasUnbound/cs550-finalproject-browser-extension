# Chrome Web Store Listing — PrintShield: Digital Fingerprint Visualizer & Mitigator

> Last Updated: 2026-12-02

## Store Listing

**Extension Name** [REQUIRED]
PrintShield: Digital Fingerprint Visualizer & Mitigator

**Short Description** [REQUIRED]
Visualizes browser fingerprinting vectors, explains tracking risks in plain language, and helps your browser blend into the crowd.

**Detailed Description** [REQUIRED]
See what websites check about your browser without cookies, learn what each detail reveals in plain language, and turn on protections to help your browser blend into the crowd.

KEY FEATURES
• Real-time detection across 11 fingerprinting techniques: Canvas rendering, WebGL graphics hardware, installed fonts, browser identity (User-Agent), HTTP request headers, screen dimensions, Web Audio, timezone, battery status, network connection info, and connected media devices.
• Plain-language explanations: Click "Learn more" on any item to see what trackers can learn, how PrintShield protects you, and whether turning it on affects normal websites.
• Live Protection Level score: A dynamic 0%–100% visual meter updates immediately as you toggle protections on or off, weighting the most identifying details highest.
• One-click protection or per-item control: Use "Turn on protection" for full recommended coverage, or toggle individual protections on and off with an Undo option.
• Live page activity feed: Watch which browser details the current webpage checks in real time.
• Built-in interactive Test Lab: Practice triggering fingerprinting checks and compare your browser's exposed details before and after enabling PrintShield.

HOW TO USE
1. Click the PrintShield icon in your browser toolbar to view the Protection Level and list of fingerprinting vectors.
2. Click "Turn on protection" (or toggle individual switches), then reload the page you are visiting so all protections take effect.
3. Click "Learn more" on any vector to read its plain-language explanation, or click "Test Lab" to try the interactive practice page.

PRIVACY
PrintShield does not collect, transmit, sell, or share any personal data or browsing history. All protection preferences and live tab counts stay strictly on your device.

PERMISSIONS
• "Read and change all your data on all websites" — Allows PrintShield to detect fingerprinting checks and apply your chosen local protections on any website you visit.
• "Read your browsing history" (tab info) — Displays the current website's hostname in the popup and clears temporary per-tab counts when you navigate or close a tab.
• "Modify privacy-related settings" — Allows turning off browser network prediction when you enable Network fingerprinting protection, and restores it when turned off.

SUPPORT
Questions, bug reports, or feedback: https://github.com/AtlasUnbound/cs550-finalproject-browser-extension/issues

Version 2.0.0 — Expanded to 11 fingerprinting vectors, added human-centered explanations, live activity feed, undo support, and updated interactive Test Lab.

**Category** [REQUIRED]
Productivity
<!-- Note: Select "Privacy & Security" if available in the Chrome Web Store Developer Dashboard category dropdown. -->

**Single Purpose** [REQUIRED]
Detects browser fingerprinting attempts on webpages, explains their privacy impact in plain language, and lets users enable local privacy mitigations.

**Primary Language** [REQUIRED]
English

## Graphics & Assets

| Asset | Dimensions | Status | Filename |
|-------|-----------|--------|----------|
| Store Icon [REQUIRED] | 128×128 PNG | ✅ Ready | icons/icon-128.png |
| Screenshot 1 [REQUIRED] | 1280×800 or 640×400 | ⬜ Not created | |
| Screenshot 2 [RECOMMENDED] | 1280×800 or 640×400 | ⬜ Not created | |
| Screenshot 3 [RECOMMENDED] | 1280×800 or 640×400 | ⬜ Not created | |
| Small Promo Tile [RECOMMENDED] | 440×280 | ⬜ Not created | |
| Marquee Promo Tile | 1400×560 | ⬜ Not created | |

### Screenshot Notes
- **Screenshot 1 (Dashboard Overview):** PrintShield popup open over a webpage showing the 0–100% Protection Level ring, "Turn on protection" button, and the 11 fingerprinting vector switches.
- **Screenshot 2 (Educational Explanations & Live Feed):** Expanded "Learn more" explanation card for a core vector (such as Canvas or WebGL) alongside the "What this page checked, live" activity feed.
- **Screenshot 3 (Interactive Test Lab Before vs. After):** The built-in `sandbox/test-lab.html` page showing raw vs. mitigated Canvas/WebGL/Navigator values with the PrintShield popup showing Strong protection.

## Permissions Justification

| Permission | Type | Justification |
|------------|------|---------------|
| storage | permissions | Saves the user's chosen fingerprint mitigation switches locally and keeps temporary per-tab detection counts for the current browsing session so the popup dashboard displays live status. |
| tabs | permissions | Displays the active tab's hostname in the popup, resets per-tab detection counters when a tab navigates or closes, and reloads or updates open tabs when the user changes font protection settings. |
| scripting | permissions | Dynamically registers the extension's local fingerprint detection and mitigation scripts at page start and applies the local font-shield stylesheet when font protection is enabled. |
| declarativeNetRequest | permissions | Applies local dynamic header rules to generalize HTTP request headers (such as User-Agent minor version, Accept-Language, Accept, and high-entropy Client Hints) when header or browser-identity protection is turned on. |
| privacy | permissions | Disables browser network prediction (`networkPredictionEnabled`) when the user enables Network fingerprinting protection, and restores it when turned off. |
| `<all_urls>` | host_permissions | Required so the user can detect and mitigate browser fingerprinting on any website they choose to visit, and so header generalization and font-shield rules apply across all sites. |

## Privacy & Data Use

### Data Collection

**Does the extension collect user data?** No

### Data Use Certification
- [x] Data is NOT sold to third parties
- [x] Data is NOT used for purposes unrelated to the extension's core functionality
- [x] Data is NOT used for creditworthiness or lending purposes

## Privacy Policy

**Privacy Policy URL** [REQUIRED]
https://github.com/AtlasUnbound/cs550-finalproject-browser-extension/blob/main/PRIVACY.md

## Distribution

**Visibility**: Unlisted (recommended for CS-550 user study participants via direct link) or Public
**Regions**: All regions

## Developer Info

**Publisher Name** [REQUIRED]
[YOUR_NAME_OR_TEAM_NAME]

**Contact Email** [REQUIRED]
[INSERT_CONTACT_EMAIL]

**Support URL / Email** [RECOMMENDED]
https://github.com/AtlasUnbound/cs550-finalproject-browser-extension/issues

**Homepage URL** [RECOMMENDED]
https://github.com/AtlasUnbound/cs550-finalproject-browser-extension

## Version History

| Version | Date | Changes | Status |
|---------|------|---------|--------|
| 2.0.0 | 2026-12-02 | Initial Chrome Web Store release with 11 fingerprinting vectors, human-centered dashboard, live activity feed, and interactive Test Lab | Draft |

## Review Notes

### Known Issues / Limitations
- Users must reload an already-open tab after toggling protections so page-start scripts and request header rules apply cleanly.
