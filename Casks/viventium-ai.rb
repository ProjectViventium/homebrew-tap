cask "viventium-ai" do
  version "0.5.3,164"
  sha256 "68d77b71040d05ae0e29e69a7b61c113d9f3c2fe0d0d71c3c3505a69475f6e26"

  url "https://github.com/ProjectViventium/viventium-ai/releases/download/v#{version.csv.first}-#{version.csv.second}/Viventium-AI-#{version.csv.first}-#{version.csv.second}.dmg"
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
    Viventium AI is not signed by Apple yet, so the first time macOS says "Not Opened".
    Choose Done, not Move to Trash. Then open System Settings, Privacy & Security, click Open Anyway
    and enter your Mac password.
    After that it opens like any other app.
  EOS
end
