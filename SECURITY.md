# Security Policy

- Blood-AntiBrowser binds its HTTP control plane strictly to `127.0.0.1` (loopback only). Do not expose it directly to the public internet without an authenticating reverse proxy and TLS terminator.
- Blood `0.0.25` TLS is unaudited and intentionally not enabled here.
- Hash tables used for untrusted keys (`geo_table`, ID uniqueness checks) use keyed SipHash `std.SecureMap` seeded via `std.crypto.SipKey.random()`.
- Proxy passwords are redacted as `***` in `/api/proxies`, `proxy list`, and MCP `list_proxies` responses, though `vault.json` stores secrets locally in plaintext so protect file permissions on your machine.
- Browser kernels are launched via structured `argv` arrays (`std.sys.Command`), never via shell command strings.
- Report security issues via GitHub Security Advisories on `fondpeacecrazy/blood-antibrowser`.
