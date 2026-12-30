# homebrew-tap

Official Homebrew tap for [`nouoxu`](https://github.com/nouoxu) standalone desktop apps (Casks: `prompt`, `forge`, `horizon`, `xubox`) and CLI tools (Formulas: `prompt`, `forge`, `horizon`, `xubox`, `xum`, `nexus`).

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

### `horizon` — 澄界 Horizon Desktop Web Browser (`Horizon.app`)

```sh
brew install --cask nouoxu/tap/horizon
```

- **App**: `/Applications/Horizon.app` (also links `horizon` CLI command)
- **Website**: [`horizon.xulang.org`](https://horizon.xulang.org)
- **Source**: [`nouoxu/horizon`](https://github.com/nouoxu/horizon)
- **Verification**: Verified against release `SHA256SUMS.txt` at [`nouoxu/horizon/releases`](https://github.com/nouoxu/horizon/releases)

### `xubox` — XuBox Container Engine Desktop App (`XuBox.app`)

```sh
brew install --cask nouoxu/tap/xubox
```

- **App**: `/Applications/XuBox.app` (also links `XuBox` CLI command)
- **Website**: [`xubox.xulang.org`](https://xubox.xulang.org)
- **Source**: [`nouoxu/xubox`](https://github.com/nouoxu/xubox)
- **Verification**: Verified against release `SHA256SUMS.txt` at [`nouoxu/xubox/releases`](https://github.com/nouoxu/xubox/releases)

## Formulas (CLI Tools)

| Formula | Version | Install | Source |
| :--- | :--- | :--- | :--- |
| `prompt` | `0.3.0` | `brew install nouoxu/tap/prompt` | [`nouoxu/prompt`](https://github.com/nouoxu/prompt) |
| `forge` | `0.3.0` | `brew install nouoxu/tap/forge` | [`nouoxu/forge`](https://github.com/nouoxu/forge) |
| `horizon` | `0.21.1` | `brew install nouoxu/tap/horizon` | [`nouoxu/horizon`](https://github.com/nouoxu/horizon) |
| `xubox` | `0.3.5` | `brew install nouoxu/tap/xubox` | [`nouoxu/xubox`](https://github.com/nouoxu/xubox) |
| `xum` | `0.4.0` | `brew install nouoxu/tap/xum` | [`nouoxu/xum`](https://github.com/nouoxu/xum) |
| `nexus` | `0.3.0` | `brew install nouoxu/tap/nexus` | [`nouoxu/nexus`](https://github.com/nouoxu/nexus) |

- All formulas support macOS (`arm64` / `x64`) and Linux (`arm64` / `x64`) with real SHA-256 digests verified against each release's `SHA256SUMS` or `SHA256SUMS.txt`.
- [`nouoxu/xullm`](https://github.com/nouoxu/xullm) releases currently ship 3 targets (`macos-arm64`, `linux-x64`, `windows-x64`) and are available directly from [GitHub Releases](https://github.com/nouoxu/xullm/releases).

## Release Sync Automation (`scripts/sync_release.py`)

No placeholder or unverified SHA-256 digests are committed to live `Formula/` or `Casks/`. To update or add any of the 7 public `nouoxu` formulas (`prompt`, `forge`, `horizon`, `xubox`, `xum`, `xullm`, `nexus`) and 4 macOS casks (`prompt`, `forge`, `horizon`, `xubox`) from a published release's real `SHA256SUMS[.txt]`:

```sh
python3 scripts/sync_release.py --list
python3 scripts/sync_release.py --app horizon --version 0.1.0 --sums-url https://github.com/nouoxu/horizon/releases/download/v0.1.0/SHA256SUMS.txt
python3 scripts/test_sync_release.py
```
