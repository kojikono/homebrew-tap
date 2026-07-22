# kojikono/homebrew-tap

Homebrew tap for [kotodama](https://github.com/kojikono/kotodama) — local
Whisper voice input for macOS (Apple Silicon).

## Install

```bash
brew install --cask kojikono/tap/kotodama
```

`kojikono/tap` expands to this repository (`kojikono/homebrew-tap`).

The build is unsigned; the Cask clears the Gatekeeper quarantine on install so
the app launches without the right-click "Open" workaround.

## Updating

`Casks/kotodama.rb` is bumped automatically by the kotodama release workflow
when a `vX.Y.Z` tag is built (it computes the `.dmg` checksum and pushes the new
`version` / `sha256` here). See
[`packaging/homebrew/`](https://github.com/kojikono/kotodama/tree/main/packaging/homebrew)
in the main repo for details and the manual fallback.
