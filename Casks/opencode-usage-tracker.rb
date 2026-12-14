cask "opencode-usage-tracker" do
  version "1.1.0"
  sha256 "3bfae100ca9069ad7f7928aaf8f9b40ba8549f1aec614018726f041c8ffb97bd"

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