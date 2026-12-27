cask "opencode-usage-tracker" do
  version "1.4.0"
  sha256 "d18fa4730cb558d93a2ab5b7d979cd7d687107f92e165ec4cb9ce1edd0b325a4"

  url "https://github.com/vtaxiarchis/opencode-usage-tracker/releases/download/v#{version}/OpenCodeUsage-macOS-universal.zip"
  name "OpenCode Usage"
  desc "Native macOS menu bar app and OpenCode plugin that track OpenCode Console usage"
  homepage "https://github.com/vtaxiarchis/opencode-usage-tracker"

  app "OpenCodeUsage.app"

  depends_on macos: :ventura

  # Ad-hoc signed: Gatekeeper prompts once the first time it's opened.
  zap trash: [
    "~/Applications/OpenCodeUsage.app",
    "~/Library/Preferences/ai.opencode.usage.plist",
    "~/.config/opencode/plugins/opencode-usage-tracker",
  ]
end