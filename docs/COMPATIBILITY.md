# Compatibility Matrix: Blood-AntiBrowser vs Moltskin-Browser

> **Honesty notice:** `yushui2022/Moltskin-Browser` consists of two distinct layers:
> 1. **A patched Chromium 159 C++ fork** (10 C++ binary patches for Canvas/WebGL/Audio/Navigator spoofing at the rendering engine level, requiring tens of gigabytes of RAM/disk to build).
> 2. **A local Python/FastAPI control plane** (profiles, coherent fingerprints, proxies, cookies, TOTP 2FA, REST API, desktop/web console UI, CLI, browser launcher, MCP server).
>
> **Blood-AntiBrowser** replaces **Layer 2** in pure **Blood 0.0.25** (`std` + `std.json` + `std.crypto`, **0 third-party dependencies**, tiny native executable). It orchestrates real locally installed browser kernels (`blood-browser`, Google Chrome, Microsoft Edge, Chromium). It does **not** bundle or compile a patched Chromium C++ binary.

## Supported (Implemented & Verified Live)

| Capability | Blood-AntiBrowser Implementation |
|---|---|
| Pure zero-dep control plane | 5-package Blood `0.0.25` workspace (`core`, `store`, `runtime`, `server`, `apps/blood-antibrowser`) |
| Isolated profile storage | `vault.json` pretty JSON + per-profile `<vault>/profiles/<id>/` & `profile-meta.json` |
| Deterministic coherent fingerprints | Windows x64, macOS arm64, Linux x86_64 matched UA, platform, WebGL GPU, screen, cores, RAM, locale, timezone, seeds |
| Coherence auditor | `check_coherence()` flags OS/UA/platform/GPU/WebRTC/dimension contradictions (`verify` CLI, API, MCP) |
| Fingerprint reset | `reset_fingerprint()` rotates seed while preserving OS, locale, timezone |
| Universal proxy parser | `host:port`, `host:port:user:pass`, `scheme://host:port`, `scheme://user:pass@host:port` (HTTP/HTTPS/SOCKS5/SOCKS4) |
| Password redaction | `redact_proxy_url()` + redacted `/api/proxies` and `list_proxies` MCP responses |
| Geo/locale/timezone alignment | Keyed SipHash `std.SecureMap` country map (20 countries) aligning profile timezone, locale, and languages |
| Live TCP & DNS proxy probe | `runtime.probe_tcp()` using `std.sys.Dns.resolve` + `std.sys.Net.connect` with 1.5s timeout & RTT ms |
| Real RFC 6238 TOTP 2FA | Pure Blood Base32 + `std.crypto.hmac_sha1_into` + dynamic truncation + `otpauth://` URI parser (verified against RFC vectors) |
| Cookie management | JSON & Netscape `cookies.txt` export/import, cross-profile copy with optional domain filter |
| Multi-kernel detection | Detects `blood-browser.exe`, Chrome/Chromium, and Microsoft Edge (`BLOOD_BROWSER_PATH`, `BLOOD_ANTIBROWSER_CHROME_PATH` overrides) |
| Real browser launcher | Detached `std.sys.spawn_io` + `detach()` returning PID + `std.sys.Process.kill` stop |
| `blood-browser` CDP args | Passes real `serve --cdp --port=N --host=127.0.0.1 --no-first-page --user-data-dir=... --window-size=... --user-agent=... --lang=... --proxy-server=...` (supported on Linux/WSL; Blood Browser's experimental Windows build disables `serve --cdp`) |
| Chromium/Edge launch flags | `--user-data-dir`, `--remote-debugging-port`, `--proxy-server`, `--user-agent`, `--lang`, `--window-size`, `--force-webrtc-ip-handling-policy`, `--disable-blink-features=AutomationControlled` |
| CDP endpoint probe | `GET /json/version` on `127.0.0.1:<port>` |
| Localhost REST API | 25+ endpoints bound strictly to `127.0.0.1` |
| Offline Web Console UI | Self-contained obsidian/crimson UI at `/__ui` (zero external CDN requests) |
| Quiet stdio MCP server | 23 JSON-RPC tools over stdio with zero stdout leakage |

## Partial

| Capability | Notes |
|---|---|
| Authenticated proxies in Chrome/Edge | Parsed, stored, redacted, and TCP-probed, **but** Chrome/Edge `--proxy-server` does not accept inline `user:pass`; requires a local relay or proxy-auth extension (explicitly surfaced in `LaunchPlan.note`). |
| Schedules / Warmup tasks | CRUD storage in `vault.json` (API + MCP); no background cron daemon yet (use OS Task Scheduler / cron calling `blood-antibrowser profiles launch`). |
| Groups & tags | Stored, filtered, and returned via REST/CLI/MCP. |

## Missing (Out of Scope for Layer 2)

| Capability | Reason |
|---|---|
| Patched Chromium C++ binary (10 C++ patches) | Requires compiling full Chromium (~100 GB disk / 20–64 GB RAM). Blood-AntiBrowser runs existing host kernels instead. |
| C++ Canvas / WebGL / AudioContext / ClientRects noise injection | Cannot be injected purely by Chromium CLI flags without a patched engine or CDP/extension script injection. |
| Built-in local SOCKS5 / TLS MITM auth proxy relay | Not bundled; keeps binary tiny, zero-dep, and avoids unaudited TLS termination. |
| TLS / HTTPS server on the control plane | Blood `0.0.25` TLS is unaudited; REST API binds strictly to `127.0.0.1` HTTP only. |
| In-page DOM clicking / typing / form-fill MCP tools (Moltskin's ~40 CDP tools) | Connect Playwright, Puppeteer, or `blood-browser mcp` directly to the profile's `127.0.0.1:<cdp_port>` endpoint. |
| Extension store / Chrome Web Store installer | Not implemented in v0.1.0. |
| Multi-user cloud sync | Deliberately local-first (`vault.json` only, zero telemetry). |
