# Contributing

1. Install Blood `0.0.25` and Clang 16+.
2. Keep `pkg/core` strictly pure (`caps: []`). Put filesystem access in `pkg/store` and OS/network access in `pkg/runtime` or `pkg/server`.
3. Never commit compiled binaries (`*.exe`), `blood-antibrowser-vault/`, or secrets.
4. Run all checks before opening a PR:

```sh
blood check
blood lint
blood test
blood build antibrowser.main -o blood-antibrowser.exe
```

`blood lint` must report `0 lint findings`.
