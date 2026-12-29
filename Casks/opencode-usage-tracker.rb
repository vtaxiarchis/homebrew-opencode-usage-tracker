cask "opencode-usage-tracker" do
  version "1.5.0"
  sha256 "602f9f23b0eeac81688a42b049e8b21fa40dbfa31d3b914bbdf83065b64f36ca"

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