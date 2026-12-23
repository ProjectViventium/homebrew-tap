cask "viventium-ai" do
  version "0.5.3,158"
  sha256 "d39207870c8b3adaacfec3572786bf302fad6ce48cf46e1cfee5781c589a5953"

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
