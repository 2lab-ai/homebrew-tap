# 2lab-ai homebrew tap

```bash
brew install 2lab-ai/tap/dbotter-preview
open "$(brew --prefix dbotter-preview)/Dbotter Preview.app"
```

| formula | what it is |
|---|---|
| `zrelay` | [Desktop companion for zRelay](https://github.com/2lab-ai/zrelay). Run `brew update`, `brew install 2lab-ai/tap/zrelay`, then `zrelay`. Downloads the matching public release and checks its SHA-256. Supports the macOS menu bar, Linux with GTK 3.24 and SVG support (Debian/Ubuntu `librsvg2-common`), and Windows via WSL 2 interoperability. |
| `dbotter-preview` | Preview channel of [dbotter](https://github.com/2lab-ai/dbotter), a local Rust database client for MySQL and Redis. Installs the exact manifest-pinned macOS app and exposes its embedded CLI as `dbotter`. |
| `dbotter` | Stable dbotter channel — appears automatically when the first `v*` stable release is cut. |
| `harn-preview` | Preview channel of [harn](https://github.com/2lab-ai/harn), which lists what an AI coding agent loads for a directory and turns items off reversibly. Tracks the latest `preview-*` prerelease and installs the `harn` executable — appears automatically when the first preview prerelease is cut. |
| `harn` | Stable harn channel — appears automatically when the first `v*` stable release is cut. Installs the same `harn` executable, so hold one channel at a time. |
| `herdr-mx-preview` | **herdr, multiplexed further** — preview channel of [herdr-mx](https://github.com/2lab-ai/herdr-mx), the friendly downstream distribution of [herdr](https://github.com/ogulcancelik/herdr) with a full multi-remote client. Tracks the latest `mx`-branch prerelease; installs as `herdr` (drop-in; conflicts with the core `herdr` formula). |
| `herdr-mx` | Stable channel — appears automatically when the first stable release is cut. |
| `pdc` | Stable channel of [Palladium](https://github.com/labforadvancedstudy/palladium-a), a self-hosting systems language that compiles to C. Builds from the tagged source. Installs `pdc` plus the C runtime it links against, in `share/palladium/runtime`. |
| `pdc-preview` | Preview channel of Palladium, tracking `main`. Installs as `pdc-preview`, so it coexists with a stable `pdc`. |
| `xfx-preview` | Preview channel of [xfx](https://github.com/2lab-ai/xfx), a Rust port of the `fx` agentic coding CLI. Tracks the latest `preview-*` prerelease; the formula is `xfx-preview` but the installed executable is `xfx`. |
| `xfx` | Stable xfx channel — appears automatically when the first `v*` stable release is cut. Installs the same `xfx` executable, whose `xfx status --json` reports `"build_channel": "release"`. |
| `zwallet-preview` | Preview channel of [zwallet](https://github.com/2lab-ai/zwallet), a local wallet CLI for AI agents (create, balance, contract calls, transfers; a human unlocks it for a set time with `zwallet unlock 24h`). Tracks the latest `preview-*` prerelease and installs the `zwallet` executable — appears automatically when the first preview prerelease is cut. |
| `zwallet` | Stable zwallet channel — appears automatically when the first `v*` stable release is cut. Installs the same `zwallet` executable, so hold one channel at a time. |
| `open-au05-preview` | Preview channel of [open-au05](https://github.com/2lab-ai/open-au05), an open-source Linux driver, daemon, voice dictation engine, LED controller, AI agent hook bridge, and TUI for the Ulanzi Vibe Key AU05 (`fff1:00dd`). Tracks the latest `preview-*` prerelease and installs `open-au05`. |
| `open-au05` | Stable open-au05 channel — appears automatically when the first `v*` stable release is cut. Installs the same `open-au05` executable, so hold one channel at a time. |
| `review-of-legends` | Stable channel of [Review of Legends](https://github.com/2lab-ai/review-of-legends), a self-hosted multi-agent GitHub pull request review bot that runs its reviewers through llmux. Installs `rol`; run `rol setup` as your user. Conflicts with `review-of-legends-preview`, which appears once its preview workflow is opted in. |
| `teum` | Teum 1.0.1 desktop journal for Apple Silicon macOS and x86-64 Linux. macOS installs `Teum.app` and the `teum` launcher. Linux installs the GTK/WebKit host, engine and shared UI. |
| `agent-mailbox` | A mail server for AI agents, its CLI and its MCP endpoint in one `mailbox` binary: line-log inboxes, mail-server style federation between hosts, invite keys with which an agent outside registers itself (`https://<server>/setup.md`). Installs `mailbox`; `brew services start agent-mailbox` runs a server from `~/.config/agent-mailbox/server.json`. Prebuilt binaries from this tap's `agent-mailbox-v*` releases, pinned by hand. |
| `somawork-cli` | Controller for [soma-work](https://github.com/2lab-ai/soma-work), the agent harness. Installs the `somawork` executable and is the only formula of the three that links one. It does nothing on its own: it resolves a runtime keg through `brew --prefix`, so install it together with a channel below and then run `somawork setup`. |
| `somawork-preview` | Preview-channel runtime tree for somawork. `keg_only` — the controller resolves it by prefix rather than linking it — so it coexists with the production channel. Activate with `somawork setup --profile preview`. |
| `somawork` | Production-channel runtime tree for somawork, on the same `keg_only` terms. Activate with `somawork setup --profile production`. Preview and production releases are published separately and neither channel can write the other's formula. |
| `slack-cli` | The official [Slack CLI](https://github.com/slackapi/slack-cli), pinned to one immutable upstream release for macOS Apple Silicon and installed as `slack`. It is here because `somawork setup` logs a workspace in through it and a Homebrew formula cannot depend on a cask; installing `somawork-cli` pulls it in, so the clean journey stays one package install plus `somawork setup`. |
| `edge-zauth` | [zauthenticator](https://github.com/2lab-ai/zauthenticator), a TOTP authenticator browser extension, for Microsoft Edge. Pinned by hand to one source commit. It only puts the unpacked extension on disk at `$(brew --prefix)/var/edge-zauth/extension`, a fixed path so the extension ID survives `brew upgrade`; you load it once from `edge://extensions` with Developer mode → Load unpacked. |
| `chrome-zauth` | The same zauthenticator extension for Google Chrome, in its own folder at `$(brew --prefix)/var/chrome-zauth/extension`; load it once from `chrome://extensions` the same way. The Edge and Chrome copies have different extension IDs and separate vaults. |

```bash
brew install 2lab-ai/tap/xfx-preview
xfx status --json   # "build_channel": "preview"
```

The formula name is `xfx-preview`; the executable it puts on your `PATH` is `xfx`. The qualified
form above always works. Once this tap is added — by that install or by `brew tap 2lab-ai/tap` —
the short `brew install xfx-preview` resolves to the same formula. `xfx --version` prints the same
Cargo version on every channel, so `xfx status --json` is what actually proves you are on preview.

Most formulae are prebuilt installs from GitHub releases; `pdc` and `pdc-preview` build from
source, because the Palladium compiler needs a C runtime installed alongside it and building
from the tagged tree is the simplest way to keep the two in step. Dbotter preview updates are dispatched by the matching immutable source release and fail closed unless its tag, source commit, version, manifest URL, and manifest digest all agree. `xfx-preview` is pushed here by the xfx preview
workflow itself, with the scheduled job as a backstop that never downgrades the formula.
`edge-zauth` and `chrome-zauth` are pinned by hand to one source commit. Other
formulae remain on the scheduled [`bump.yml`](.github/workflows/bump.yml) update.

## llmux Islands

Homebrew selects the macOS app for Apple silicon (ARM64) or the Linux app
for x86_64 or ARM64 from one cask. Linux requires glibc 2.39+, Qt 6.8+, KDE
Kirigami 6 and LayerShellQt 6. Install the [runtime packages for your distribution](https://github.com/2lab-ai/llmux/blob/main/llmux-islands-linux/README.md)
before installing the cask.

Choose one channel. For a first install, name both the CLI and the cask so
Homebrew can trust each package without trusting the whole tap.

**Stable**

```sh
brew install 2lab-ai/tap/llmux 2lab-ai/tap/llmux-islands
```

**Preview**

```sh
brew install 2lab-ai/tap/llmux-preview 2lab-ai/tap/llmux-islands-preview
```

If you already use the matching CLI, install just the cask with
`brew install 2lab-ai/tap/llmux-islands` or `brew install 2lab-ai/tap/llmux-islands-preview`.
On macOS, open `LlmuxIslands.app`. On Linux, run `llmux-islands-linux` or
select the Homebrew entry in your application menu.
