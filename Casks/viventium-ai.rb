cask "viventium-ai" do
  version "0.5.1,66"
  sha256 "7f495322135d24582232e19fa5fc42a2ae8406f03e4c787de985ca314caa6a12"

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
