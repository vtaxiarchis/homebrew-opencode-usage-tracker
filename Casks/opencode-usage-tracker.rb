cask "opencode-usage-tracker" do
  version "1.3.0"
  sha256 "0a2974cb6e3ae65102669c3a656208900e088a31a015d5e4eced08c92aa13b03"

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