# Requirements

## Running the Browser (End Users)
- **OS:** Windows 10 or Windows 11 (64-bit / x64)
- **RAM:** 4 GB minimum (8 GB+ recommended)
- **Disk Space:** ~400 MB free for the browser + space for profiles/sessions
- **External Runtimes:** **None.** Python, Node.js, and .NET are **not** required to run `app\firefox.exe`.

### Optional
- **BIN Lookup (Paid `/v1/bin`):** Your own API Base URL and API Key (disabled by default).
- **BIN Lookup (Free `binx.cz`):** Internet access (no API key required; disabled by default).
- **GitHub Updater:** Internet access and a public GitHub repository with Releases.
- **Selenium Automation:** `selenium` + matching `geckodriver` if driving the browser programmatically.

---

## Building from Source (Developers Only)
Only needed if you want to modify C++ or `about:preferences` source files and recompile Firefox:
- **MozillaBuild** (Windows MSYS2 build environment)
- **Visual Studio 2022** with *Desktop development with C++* and **Windows 10/11 SDK**
- **Rust / Cargo** (`rustup` toolchain matching Mozilla's MSRV)
- **Disk Space:** 40+ GB free for `firefox-source` and `obj-x86_64-pc-windows-msvc`
- **RAM:** 16 GB+ recommended
