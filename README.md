[![BloodPkg](https://bloodpkg.org/badge/jastfan/blood-antibrowser.svg)](https://bloodpkg.org/pkg/jastfan/blood-antibrowser/)

<p align="center">
  <img src="assets/logo.svg" alt="Blood-AntiBrowser" width="780" />
</p>

<p align="center">
  <strong>Pure Blood 0.0.25 anti-detect browser control plane</strong> — isolated profiles, coherent fingerprints, proxies, RFC 6238 TOTP 2FA, REST API, offline web console UI, and a 23-tool stdio MCP server in a single <strong>1.145 MB</strong> native binary.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Blood-0.0.25-dc1f3a?style=flat-square" alt="Blood 0.0.25" />
  <img src="https://img.shields.io/badge/Binary-1.145%20MB-16a34a?style=flat-square" alt="Binary size 1.145 MB" />
  <img src="https://img.shields.io/badge/Third--Party%20Deps-0-0f172a?style=flat-square" alt="Zero third-party deps" />
  <img src="https://img.shields.io/badge/MCP%20Tools-23-2563eb?style=flat-square" alt="23 MCP tools" />
  <img src="https://img.shields.io/badge/License-MIT-475569?style=flat-square" alt="MIT License" />
</p>

---

> **Honest Scope vs `yushui2022/Moltskin-Browser`:**
> `Moltskin-Browser` has two layers: (1) a **patched Chromium 159 C++ binary** (10 C++ patches, tens of GB to build), and (2) a **local Python/FastAPI control plane** (profiles, fingerprints, proxies, cookies, TOTP 2FA, REST API, UI, launcher, MCP).
> **Blood-AntiBrowser** replaces **Layer 2** in pure Blood `0.0.25` with zero third-party dependencies and launches real locally installed kernels (**Blood Browser**, **Google Chrome**, **Microsoft Edge**). It does **not** compile or ship a forked Chromium C++ binary.
> See [`docs/COMPATIBILITY.md`](docs/COMPATIBILITY.md) for the full **Supported / Partial / Missing** matrix.

---

## Live Console UI (`http://127.0.0.1:8787/__ui`)

Served directly from the single `blood-antibrowser.exe` binary — zero Node.js, zero Python, zero external CDN requests.

![Blood-AntiBrowser live console screenshot](assets/ui-preview.png)

---

## Why Blood-AntiBrowser?

| Metric | Moltskin-Browser Control Plane | Blood-AntiBrowser v0.1.0 |
|---|---|---|
| Language & Runtime | Python + FastAPI + Uvicorn | Pure **Blood `0.0.25`** native binary |
| Third-party packages | Pip dependency tree | **0** (`std`, `std.json`, `std.crypto`, `std.sys`) |
| Binary size (Windows x64) | Python env + patched Chromium | **1.145 MB** (`1,200,640 bytes`) |
| Localhost Console UI | Web dashboard | Self-contained offline HTML/CSS/JS at `/__ui` |
| 2FA / TOTP | Built-in TOTP helper | Real **RFC 6238 HMAC-SHA1** (`std.crypto.hmac_sha1_into`) |
| Proxy parsing & probing | Proxy manager | 4 formats, password redaction, SipHash geo-align, DNS+TCP RTT probe |
| Agent integration | MCP server (72 tools incl. DOM) | Quiet stdio MCP (**23** control-plane tools; attach CDP for DOM) |
| Windows browser kernels | Bundled Chromium 159 fork | Auto-detects **Chrome**, **Edge**, and **Blood Browser** |

---

## Quick Start

### Option 1 — Build from source (Blood `0.0.25` + Clang 16+)

```sh
git clone https://github.com/jastfan/antibrowser.git
cd antibrowser
blood check
blood lint
blood test
blood build antibrowser.main -o blood-antibrowser.exe
```

### Option 2 — Release Installer

**Windows (PowerShell):**
```powershell
irm https://raw.githubusercontent.com/jastfan/antibrowser/main/install.ps1 | iex
```

**Linux / macOS:**
```sh
curl -fsSL https://raw.githubusercontent.com/jastfan/antibrowser/main/install.sh | sh
```

### Run the Demo

```sh
blood-antibrowser doctor                  # detect Blood Browser, Chrome, Edge
blood-antibrowser init ./my-vault         # create starter vault (3 coherent profiles)
blood-antibrowser serve --vault ./my-vault --port 8787
```

On Windows, double-click [`START_DEMO.bat`](START_DEMO.bat) next to `blood-antibrowser.exe` to start the server and open `http://127.0.0.1:8787/__ui`.

![Blood-AntiBrowser CLI demo](assets/cli-demo.svg)

---

## CLI Highlights

Full command reference: [`docs/CLI.md`](docs/CLI.md).

```sh
# Detect installed browser kernels
blood-antibrowser doctor --json

# Create and audit a coherent isolated profile
blood-antibrowser profiles create --name "US Store" --os windows --group shop --vault ./my-vault
blood-antibrowser profiles verify us-store --vault ./my-vault
blood-antibrowser profiles args us-store --kernel chrome --headless --vault ./my-vault

# Parse 4 proxy formats, test live TCP reachability, and align profile geo
blood-antibrowser proxy parse "http://alice:secret@10.0.0.2:8080" --country DE
blood-antibrowser proxy add "http://127.0.0.1:8080" --id local-jp --country JP --vault ./my-vault
blood-antibrowser proxy test local-jp --vault ./my-vault
blood-antibrowser proxy align us-store local-jp --vault ./my-vault

# Real RFC 6238 TOTP 2FA (matches official SHA-1 test vectors)
blood-antibrowser totp GEZDGNBVGY3TQOJQGEZDGNBVGY3TQOJQ --at 59 --digits 8
# -> 94287082  (1s left)

# Export, copy, and import Netscape cookies.txt or JSON cookies
blood-antibrowser cookies export us-shop-01 -o cookies.txt --vault ./my-vault
blood-antibrowser cookies copy us-shop-01 uk-social-02 --domain example.com --vault ./my-vault
blood-antibrowser cookies import uk-social-02 cookies.txt --vault ./my-vault

# Launch a real isolated kernel and probe its CDP endpoint
blood-antibrowser profiles launch us-shop-01 --kernel chrome --headless --vault ./my-vault
```

> **Windows Blood Browser note:** Blood Browser's experimental Windows build disables `serve --cdp` (Linux/WSL only). On Windows, Blood-AntiBrowser launches Chrome or Edge with full `--user-data-dir` and live `--remote-debugging-port` CDP support.

---

## MCP Integration (23 Quiet Stdio Tools)

Connect Claude Desktop, Cursor, or any MCP client using [`skills/blood-antibrowser/SKILL.md`](skills/blood-antibrowser/SKILL.md):

```json
{
  "mcpServers": {
    "blood-antibrowser": {
      "command": "blood-antibrowser",
      "args": ["mcp", "--vault", "./blood-antibrowser-vault"]
    }
  }
}
```

Tools include: `list_profiles`, `get_profile`, `create_profile`, `delete_profile`, `verify_profile`, `reset_fingerprint`, `get_launch_args`, `launch_profile`, `stop_profile`, `check_cdp`, `engine_info`, `stats`, `list_groups`, `list_schedules`, `list_proxies`, `parse_proxy`, `create_proxy`, `test_proxy`, `align_profile_proxy`, `get_profile_totp`, `get_cookies`, `add_cookie`, `copy_cookies`.

Every line written to stdout is a strict JSON-RPC 2.0 frame with zero debug banners or log leaks.

---

## Architecture

![Blood-AntiBrowser capability-isolated architecture](assets/architecture.svg)

See [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) for capability boundaries and security guarantees (`127.0.0.1` loopback binding, SipHash `std.SecureMap`, structured `argv` launch, redacted proxy passwords).

---

## Verified Checks (v0.1.0, Windows 10 x64)

- `blood check` → `ok: check` (`27` `.blood` files including manifests & tests, `4,129` lines)
- `blood lint` → `ok: 0 lint findings`
- `blood test` → `13/13` passed (`0` failed, `0` skipped), including official RFC 6238 SHA-1 vectors & `MemFs` store tests
- `blood build antibrowser.main -o blood-antibrowser.exe` → `1.145 MB` (`1,200,640 bytes`, budget `2.0 MB`)
- Live E2E suite → **`27/27` passed**: kernel detection (`blood-browser`, Chrome, Edge), vault init/check, profile CRUD/verify/reset/args, 4 proxy formats + live TCP probe, geo-align, RFC 6238 TOTP cross-checked against Python `hmac`, Netscape cookie export/copy/import, live REST API, real Chrome `159.0.8154.113` isolated launch + live CDP `/json/version` probe + PID stop, and strict 23-tool quiet stdio MCP.

---

## Documentation

- [`docs/COMPATIBILITY.md`](docs/COMPATIBILITY.md) — Supported / Partial / Missing vs Moltskin-Browser
- [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) — Capability isolation & security boundaries
- [`docs/CLI.md`](docs/CLI.md) — Complete CLI flags and environment variables
- [`skills/blood-antibrowser/SKILL.md`](skills/blood-antibrowser/SKILL.md) — Agent skill & MCP configuration
- [`CHANGELOG.md`](CHANGELOG.md) · [`CONTRIBUTING.md`](CONTRIBUTING.md) · [`SECURITY.md`](SECURITY.md) · [`LICENSE`](LICENSE) (MIT)
