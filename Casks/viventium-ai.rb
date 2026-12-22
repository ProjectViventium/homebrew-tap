cask "viventium-ai" do
  version "0.5.3,150"
  sha256 "e6acd618b4a836ef76b1f34248758bd75fb891be68d3ffec3b1289608c8301cd"

  url "https://github.com/ProjectViventium/viventium-ai/releases/download/v#{version.csv.first}/Viventium-AI-#{version.csv.first}-#{version.csv.second}.dmg"
  name "Viventium AI"
  desc "Personal AI that remembers you and gets long work done while you talk"
  homepage "https://viventium.ai/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Viventium AI.app"

  zap launchctl: "ai.viventium-light.package.keep",
      trash:     [
        "~/.viventium-light",
        "~/.viventium-light-home",
        "~/Library/Application Support/Viventium Light",
        "~/Library/LaunchAgents/ai.viventium-light.package.keep.plist",
        "~/Library/Preferences/ai.viventium.light.plist",
      ]

  caveats <<~EOS
    Viventium AI is not signed by Apple yet, so macOS stops its first open once.
    Open System Settings, then Privacy & Security, click Open Anyway and enter your Mac password.
    After that it opens like any other app.
  EOS
end
