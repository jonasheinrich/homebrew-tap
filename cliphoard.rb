cask "cliphoard" do
  version "0.2"
  sha256 "4fb8f537632b383417e673e1a449bd823fa115d10b55b4d816e9bb4b07ceea08"

  url "https://github.com/jonasheinrich/Cliphoard/releases/download/v#{version}/Cliphoard-#{version}.dmg"
  name "Cliphoard"
  desc "Clipboard history for text"
  homepage "https://github.com/jonasheinrich/Cliphoard"

  depends_on macos: :sequoia

  app "Cliphoard.app"

  zap trash: [
    "~/Library/Application Support/dev.local.Cliphoard",
    "~/Library/Preferences/dev.local.Cliphoard.plist",
  ]

  caveats <<~EOS
    Cliphoard isn't notarized by Apple yet, so macOS blocks its first launch.
    Open System Settings > Privacy & Security and click "Open Anyway".
  EOS
end
