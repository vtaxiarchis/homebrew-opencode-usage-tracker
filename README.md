# homebrew-opencode-usage-tracker

Homebrew tap for [OpenCode Usage Tracker](https://github.com/vtaxiarchis/opencode-usage-tracker), a native macOS menu bar app and OpenCode plugin that track your OpenCode Console usage and Go allowances.

## Install

```bash
brew tap vtaxiarchis/homebrew-opencode-usage-tracker
brew install --cask opencode-usage-tracker
```

The cask installs the app. The OpenCode plugin (the `console_usage` tool and `/usage` command) is optional and installed from a clone:

```bash
git clone https://github.com/vtaxiarchis/opencode-usage-tracker.git
cd opencode-usage-tracker
./scripts/install-plugin.sh
```

## Automatic cask updates

`.github/workflows/sync-cask.yml` runs daily at 07:17 UTC (and on manual dispatch). It reads the latest release from `vtaxiarchis/opencode-usage-tracker`, downloads `OpenCodeUsage-macOS-universal.zip`, computes its sha256, and commits the new `version`/`sha256` to `Casks/opencode-usage-tracker.rb` using this repository's own `GITHUB_TOKEN`. No cross-repository secret or PAT is needed.

To sync immediately:

```bash
gh workflow run sync-cask.yml -R vtaxiarchis/homebrew-opencode-usage-tracker
```

## Notes

- The app is **ad-hoc signed**, so macOS Gatekeeper prompts the first time you open it: right-click → **Open**.
- Source and build instructions live in the main [OpenCode Usage Tracker](https://github.com/vtaxiarchis/opencode-usage-tracker) repository.
