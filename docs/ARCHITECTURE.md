# Architecture

Blood-AntiBrowser uses Blood `0.0.25`'s package capability isolation so pure domain logic is separated from filesystem, networking, DNS, clock, and process spawning.

## Workspace Packages

| Package | Capabilities | Responsibility |
|---|---|---|
| `pkg/core` | `[]` (pure) | Types (`@derive(std.Json)`), fingerprint generator, coherence checker, proxy parser, SipHash geo table, RFC 6238 TOTP (`std.crypto.hmac_sha1_into`), Netscape cookie codec, vault validator, starter vault |
| `pkg/store` | `[.Fs]` | Pretty JSON `vault.json` load/save, isolated profile directory creation (`profile-meta.json`), cookie import/export (Netscape TSV + JSON), cross-profile cookie copy, `MemFs` unit tests |
| `pkg/runtime` | `[.Fs, .Net, .Clock, .Process, .Stdio]` | Browser kernel detection (`blood-browser`, Chrome, Edge), pure `build_launch_plan`, DNS + TCP proxy probe with RTT ms, CDP `/json/version` probe, detached `spawn_io` launch & `Process.kill` stop |
| `pkg/server` | `[.Fs, .Net, .Clock, .Process, .Stdio]` | HTTP/1.1 parser & codec, localhost-only `127.0.0.1` REST API (25+ endpoints), offline obsidian Web Console UI (`/__ui`), 23-tool quiet stdio MCP server |
| `apps/blood-antibrowser` | `[.Fs, .Net, .Clock, .Env, .Stdio, .Random, .Process]` | Single native CLI binary seeding `std.crypto.SipKey.random()` at startup |

## Security Boundaries

- **Localhost binding only:** `serve_api` binds `std.sys.Ipv4Addr { addr: 0x7f00_0001u32 }` (`127.0.0.1`).
- **HashDoS resistance:** Lookup tables (`geo_table`, duplicate ID validators) use keyed SipHash `std.SecureMap` seeded from OS randomness at runtime (`std.crypto.SipKey.random()`).
- **Zero shell interpolation:** Browser kernels are spawned via structured `argv` (`std.sys.Command { program, args }`), never via `cmd /c` or `sh -c`.
- **Quiet MCP stdio:** `handle_mcp_line` never writes debug or status banners to stdout; every stdout line is a single valid JSON-RPC 2.0 object.
- **Password redaction:** `/api/proxies` and MCP `list_proxies` replace non-empty proxy passwords with `***`.
