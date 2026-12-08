cask "drone" do
  arch arm: "arm64", intel: "x64"

  version "0.39.1"
  sha256 arm:   "60ec977c56c4116245b8403b97c992cb17d8cc0dbf98633f3d337d418dbce3b5",
         intel: "c7ae2fa3c5c91a85681e848593e0c6f6c62e6a6f955541b5754c84b369801c4d"

  url "https://github.com/Gyoungwe/Drone/releases/download/v#{version}/drone-mac-#{arch}.dmg"
  name "Drone"
  desc "Local-first scientific research workbench built on the Pi coding agent"
  homepage "https://github.com/Gyoungwe/Drone"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "Drone.app"

  zap trash: [
    "~/Library/Application Support/Drone",
    "~/Library/Caches/ai.drone.desktop",
    "~/Library/Preferences/ai.drone.desktop.plist",
    "~/Library/Saved Application State/ai.drone.desktop.savedState",
  ]

  caveats <<~EOS
    Drone is distributed as an open-source ad-hoc signed macOS application.
    If macOS Gatekeeper blocks the first launch, clear the quarantine flag:
      xattr -cr /Applications/Drone.app
  EOS
end
