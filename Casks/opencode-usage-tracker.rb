cask "opencode-usage-tracker" do
  version "1.0.0"
  sha256 "b65932e8027a23b41045b6156438b9df3ade0d2fa8fb3a6faac0794bd0262b6f"

  url "https://github.com/vtaxiarchis/opencode-usage-tracker/releases/download/v#{version}/OpenCodeUsage-macOS-universal.zip"
  name "OpenCode Usage"
  desc "Native macOS menu bar app and OpenCode plugin that track OpenCode Console usage"
  homepage "https://github.com/vtaxiarchis/opencode-usage-tracker"

  app "OpenCodeUsage.app"

  depends_on macos: ">= :ventura"

  # Ad-hoc signed: Gatekeeper prompts once the first time it's opened.
  zap trash: [
    "~/Applications/OpenCodeUsage.app",
    "~/Library/Preferences/ai.opencode.usage.plist",
    "~/.config/opencode/plugins/opencode-usage-tracker",
  ]
end