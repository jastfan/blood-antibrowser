# CLI Reference

```text
blood-antibrowser init [dir]
blood-antibrowser doctor [--json]
blood-antibrowser engines [--json]
blood-antibrowser check <vault.json> [--json]
blood-antibrowser serve [--vault DIR] [--port 8787]

blood-antibrowser profiles list [--vault DIR] [--json]
blood-antibrowser profiles create --name NAME [--os windows|macos|linux] [--group G] [--kernel auto|chrome|edge|blood-browser] [--locale en-US] [--tz America/New_York] [--vault DIR] [--json]
blood-antibrowser profiles show <id> [--vault DIR]
blood-antibrowser profiles verify <id> [--vault DIR] [--json]
blood-antibrowser profiles reset <id> [--vault DIR] [--json]
blood-antibrowser profiles args <id> [--kernel K] [--headless] [--url URL] [--vault DIR]
blood-antibrowser profiles launch <id> [--kernel K] [--headless] [--url URL] [--vault DIR] [--json]
blood-antibrowser profiles stop <id> [--vault DIR]
blood-antibrowser profiles delete <id> [--vault DIR]

blood-antibrowser proxy list [--vault DIR] [--json]
blood-antibrowser proxy parse "<proxy>" [--country CC]
blood-antibrowser proxy add "<proxy>" [--id ID] [--country CC] [--vault DIR]
blood-antibrowser proxy test <proxy-id-or-string> [--vault DIR] [--json]
blood-antibrowser proxy align <profile-id> <proxy-id> [--vault DIR]

blood-antibrowser totp <base32-secret|profile-id> [--vault DIR] [--at UNIX_S] [--digits 6|8] [--json]

blood-antibrowser cookies export <profile-id> -o <out.txt|out.json> [--vault DIR]
blood-antibrowser cookies import <profile-id> <in.txt|in.json> [--vault DIR]
blood-antibrowser cookies copy <from-id> <to-id> [--domain SUBSTR] [--vault DIR]

blood-antibrowser mcp [--vault DIR]
blood-antibrowser version
blood-antibrowser help
```

## Environment Variables

| Variable | Purpose |
|---|---|
| `BLOOD_ANTIBROWSER_HOME` | Default vault directory (fallback: `./blood-antibrowser-vault`) |
| `BLOOD_BROWSER_PATH` | Override path to `blood-browser` / `blood-browser.exe` |
| `BLOOD_ANTIBROWSER_CHROME_PATH` | Override path to Chrome / Chromium executable |
