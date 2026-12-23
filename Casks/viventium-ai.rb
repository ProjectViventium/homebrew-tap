cask "viventium-ai" do
  version "0.5.3,163"
  sha256 "1dba9343111a6645ce45e37e8ef0c88ad636dc9bac479df7c15c4ba00df1ca68"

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
