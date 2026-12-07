# Greeds Extras — Custom Firefox Build

**Author:** `@UncGreedy`

A custom-compiled Windows x64 Firefox build with **Greeds Extras** baked directly into **Settings (`about:preferences`)** — no external bridge server, no Python runtime, and no `.bat` launcher required.

---

## Features

### 1. Native C++ Fingerprint & WebGL Overrides
- Hooks directly into Gecko's C++ layer (`CustomConfig`, `Navigator.cpp`, `nsHttpHandler.cpp`, `ClientWebGLContext.cpp`) — no JavaScript prototype tampering.
- Spoof **User-Agent** (syncs both `navigator.userAgent` and HTTP `User-Agent` headers live), `navigator.platform`, `navigator.oscpu`, `navigator.appVersion`, **WebGL Vendor**, and **WebGL Renderer**.
- Native `navigator.webdriver` hiding (`false` by default).
- **One-click OS Presets** (Windows 11, macOS, Linux x64), **Randomize Fingerprint**, and **Reset All** (leave any field blank to keep Firefox defaults).
- **WebRTC Protection**: Default, Proxy-only ICE, or Completely Disabled.

### 2. Proxy Configuration
- **Keep Firefox Default** (no proxy set), **Direct / No Proxy (force off)**, **HTTP / HTTPS**, or **SOCKS5** (with optional SOCKS5 remote DNS).

### 3. Session Persistence, Cookies & 1-to-1 Portable Transfer
- **Startup / Shutdown Mode**: Choose between **Remember from last launch** or **Start fresh every launch** (clears cookies, cache, and history on close).
- **Cookie Action on Fingerprint Change**: Leave cookies as is, Clear cookies, or Export cookies (JSON) & clear.
- **Export / Load 1-to-1 Session (`.zip`)**: Exports your full live profile (`SessionStore` open windows/tabs/history, `prefs.js`, `cookies.sqlite`, `localStorage`/`IndexedDB`, logins, and extensions) to a `.zip` (e.g., on a USB drive) and loads it 1-to-1 on another PC.

### 4. Multi-Card Autofill (Type-In) & BIN Lookup
- Save multiple cards with nicknames/labels and select the active card.
- **Right-click any payment field → Type Card Info** to type Card Number, Expiry, CVC, or Cardholder Name character-by-character using trusted key events (`keydown`/`keypress`/`keyup`) instead of pasting — works even inside cross-origin payment iframes.
- **Optional BIN Lookup Tool** (disabled by default):
  - **Free (`binx.cz`)** — no API key required.
  - **Paid (Custom `/v1/bin` API)** — bring your own Base URL + API Key, with `gates.vpa` unsupported warnings.

### 5. GitHub Release Updater
- Built-in updater under **Greeds Extras → Session & Cookies** that checks your GitHub repo's `/releases/latest` and prompts the user when a newer version is available.

### 6. Privacy & Telemetry Stripped
- Compiled with `--disable-updater`, `--disable-crashreporter`, `--disable-default-browser-agent`, and telemetry/prefetching disabled by default.

---

## Quick Start

1. Double-click `app\firefox.exe` to launch directly (no `.bat` file or Python needed).
   - *(Optional: use `Launch-Firefox.bat` if you want to store the profile inside the local `profile\` folder instead of `%APPDATA%`.)*
2. Open **Settings** (`about:preferences`) and click **Greeds Extras** in the left sidebar.

---

## Selenium / Automation Support

Selenium (`geckodriver`) can override any Greeds Extras setting live via `FirefoxOptions`:

```python
from selenium import webdriver

options = webdriver.FirefoxOptions()
options.binary_location = r"E:\FirefoxBuild\portable-dist\Firefox-Portable\app\firefox.exe"
options.set_preference("custom.fingerprint.user_agent", "Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:136.0) Gecko/20100101 Firefox/136.0")
options.set_preference("custom.fingerprint.platform", "Win32")
options.set_preference("custom.fingerprint.oscpu", "Windows NT 10.0; Win64; x64")
options.set_preference("custom.fingerprint.webgl_vendor", "Google Inc. (NVIDIA)")
options.set_preference("custom.fingerprint.webgl_renderer", "ANGLE (NVIDIA, NVIDIA GeForce RTX 3060 Direct3D11 vs_5_0 ps_5_0, D3D11)")
options.set_preference("custom.fingerprint.hide_webdriver", True)

driver = webdriver.Firefox(options=options)
```

---

## Requirements

See [REQUIREMENTS.md](REQUIREMENTS.md) for end-user system requirements and optional build-from-source prerequisites.
