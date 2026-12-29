---
name: blood-antibrowser
description: Manage isolated browser profiles, coherent fingerprints, proxies, RFC 6238 TOTP 2FA codes, cookies, and local kernel launches via Blood-AntiBrowser MCP or CLI.
---

# Blood-AntiBrowser Skill

Use Blood-AntiBrowser when an agent needs isolated local browser profile management, proxy parsing/alignment/TCP checks, TOTP 2FA codes, cookie export/copy, or launching `blood-browser`, Chrome, or Edge with isolated `--user-data-dir` and CDP ports.

## MCP Setup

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

## Core Tools (23)

- Profiles: `list_profiles`, `get_profile`, `create_profile`, `delete_profile`, `verify_profile`, `reset_fingerprint`, `get_launch_args`, `launch_profile`, `stop_profile`, `check_cdp`
- Engines & Vault: `engine_info`, `stats`, `list_groups`, `list_schedules`
- Proxies: `list_proxies`, `parse_proxy`, `create_proxy`, `test_proxy`, `align_profile_proxy`
- Credentials & Cookies: `get_profile_totp`, `get_cookies`, `add_cookie`, `copy_cookies`

## Boundary Note

Blood-AntiBrowser manages the profile control plane and launches existing host kernels with CDP endpoints (`127.0.0.1:<cdp_port>`). For DOM automation (click/type/eval), attach your CDP client or `blood-browser mcp` to that port.
