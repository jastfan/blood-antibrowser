# Changelog

## 0.1.0 — 2026-12-29

- Initial release of **Blood-AntiBrowser**, a pure Blood `0.0.25` anti-detect browser control plane (Moltskin-Browser Layer 2 alternative) with zero third-party dependencies.
- 5-package capability-isolated workspace: `pkg/core` (pure), `pkg/store` (`[.Fs]`), `pkg/runtime`, `pkg/server`, `apps/blood-antibrowser`.
- Coherent fingerprint generator & auditor for Windows x64, macOS arm64, and Linux x86_64.
- Universal proxy parser (4 formats), password redaction, keyed SipHash geo-alignment (`std.SecureMap`), and live DNS+TCP RTT probe.
- Real RFC 6238 HMAC-SHA1 TOTP 2FA generator (`std.crypto.hmac_sha1_into`) + `otpauth://` URI parser, verified against official RFC 6238 vectors.
- Netscape `cookies.txt` and JSON cookie import/export plus cross-profile cookie copy.
- Kernel auto-detection & detached launcher (`std.sys.spawn_io` + `detach`) for `blood-browser`, Chrome/Chromium, and Edge, plus CDP `/json/version` probe.
- Localhost-only (`127.0.0.1`) REST API (25+ endpoints), offline obsidian/crimson Console UI (`/__ui`), and quiet 23-tool stdio MCP server.
