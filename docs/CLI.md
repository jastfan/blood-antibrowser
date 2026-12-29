# CLI Reference

```text
bloodskin init [dir]
bloodskin doctor [--json]
bloodskin engines [--json]
bloodskin check <vault.json> [--json]
bloodskin serve [--vault DIR] [--port 8787]

bloodskin profiles list [--vault DIR] [--json]
bloodskin profiles create --name NAME [--os windows|macos|linux] [--group G] [--kernel auto|chrome|edge|blood-browser] [--locale en-US] [--tz America/New_York] [--vault DIR] [--json]
bloodskin profiles show <id> [--vault DIR]
bloodskin profiles verify <id> [--vault DIR] [--json]
bloodskin profiles reset <id> [--vault DIR] [--json]
bloodskin profiles args <id> [--kernel K] [--headless] [--url URL] [--vault DIR]
bloodskin profiles launch <id> [--kernel K] [--headless] [--url URL] [--vault DIR] [--json]
bloodskin profiles stop <id> [--vault DIR]
bloodskin profiles delete <id> [--vault DIR]

bloodskin proxy list [--vault DIR] [--json]
bloodskin proxy parse "<proxy>" [--country CC]
bloodskin proxy add "<proxy>" [--id ID] [--country CC] [--vault DIR]
bloodskin proxy test <proxy-id-or-string> [--vault DIR] [--json]
bloodskin proxy align <profile-id> <proxy-id> [--vault DIR]

bloodskin totp <base32-secret|profile-id> [--vault DIR] [--at UNIX_S] [--digits 6|8] [--json]

bloodskin cookies export <profile-id> -o <out.txt|out.json> [--vault DIR]
bloodskin cookies import <profile-id> <in.txt|in.json> [--vault DIR]
bloodskin cookies copy <from-id> <to-id> [--domain SUBSTR] [--vault DIR]

bloodskin mcp [--vault DIR]
bloodskin version
bloodskin help
```

## Environment Variables

| Variable | Purpose |
|---|---|
| `BLOODSKIN_HOME` | Default vault directory (fallback: `./bloodskin-vault`) |
| `BLOOD_BROWSER_PATH` | Override path to `blood-browser` / `blood-browser.exe` |
| `BLOODSKIN_CHROME_PATH` | Override path to Chrome / Chromium executable |
