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

## Notes

- The app is **ad-hoc signed**, so macOS Gatekeeper prompts the first time you open it: right-click → **Open**.
- Source and build instructions live in the main [OpenCode Usage Tracker](https://github.com/vtaxiarchis/opencode-usage-tracker) repository.