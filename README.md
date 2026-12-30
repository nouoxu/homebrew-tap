# homebrew-tap

Official Homebrew tap for [`nouoxu`](https://github.com/nouoxu) standalone desktop apps (`prompt`, `forge`) and CLI tools (`xum`, `prompt`).

## Desktop Apps (Casks — Recommended on macOS)

Install native macOS `.app` bundles into `/Applications` so you can launch directly from Launchpad, Spotlight, Finder, or Dock (optional CLI wrappers are linked automatically into `PATH`):

### `prompt` — 令台 Prompt Desktop Terminal Emulator (`Prompt.app`)

```sh
brew install --cask nouoxu/tap/prompt
```

- **App**: `/Applications/Prompt.app` (also links `prompt` and `xush` CLI commands)
- **Website**: [`prompt.xulang.org`](https://prompt.xulang.org)
- **Source**: [`nouoxu/prompt`](https://github.com/nouoxu/prompt)
- **Verification**: Verified against release `SHA256SUMS.txt` at [`nouoxu/prompt/releases`](https://github.com/nouoxu/prompt/releases)

### `forge` — 天工 Forge Desktop Code & Text Editor (`Forge.app`)

```sh
brew install --cask nouoxu/tap/forge
```

- **App**: `/Applications/Forge.app` (also links `forge` CLI command)
- **Website**: [`forge.xulang.org`](https://forge.xulang.org)
- **Source**: [`nouoxu/forge`](https://github.com/nouoxu/forge)
- **Verification**: Verified against release `SHA256SUMS.txt` at [`nouoxu/forge/releases`](https://github.com/nouoxu/forge/releases)

## Formulas (CLI Tools)

### `xum` — GPU-First Multi-Core Media & AI Engine

```sh
brew install nouoxu/tap/xum
xum --version
xum doctor
```

- **Source**: [`nouoxu/xum`](https://github.com/nouoxu/xum)
- **Platforms**: macOS (`arm64` / `x64`), Linux (`arm64` / `x64`)
- **Verification**: Verified against release `SHA256SUMS` at [`nouoxu/xum/releases`](https://github.com/nouoxu/xum/releases)

### `prompt` (CLI-only formula for Linux / headless)

```sh
brew install nouoxu/tap/prompt
prompt --version
prompt --smoke
xush --version
```

- **Commands included**: `prompt`, `xush` (with bundled `assets/` fonts/icons and default `config.xun`)
- **License**: MIT License
- **Website**: [`prompt.xulang.org`](https://prompt.xulang.org)
- **Source**: [`nouoxu/prompt`](https://github.com/nouoxu/prompt)
- **Platforms**: macOS (`arm64` / `x64`), Linux (`arm64` / `x64`)

## Release Sync Automation (`scripts/sync_release.py`)

No placeholder or unverified SHA-256 digests are committed to live `Formula/` or `Casks/`. To update or add any of the 7 public `nouoxu` formulas (`prompt`, `forge`, `horizon`, `xubox`, `xum`, `xullm`, `nexus`) and 4 macOS casks (`prompt`, `forge`, `horizon`, `xubox`) from a published release's real `SHA256SUMS[.txt]`:

```sh
python3 scripts/sync_release.py --list
python3 scripts/sync_release.py --app horizon --version 0.1.0 --sums-url https://github.com/nouoxu/horizon/releases/download/v0.1.0/SHA256SUMS.txt
python3 scripts/test_sync_release.py
```
