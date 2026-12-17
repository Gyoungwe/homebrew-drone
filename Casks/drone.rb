cask "drone" do
  version "0.42.0"
  sha256 "992df9692de9ebeea67819d2be3f590eabe7a68bd65281fdc98751e6d8d6a257"

  url "https://github.com/Gyoungwe/Drone/releases/download/v#{version}/drone-mac-arm64.dmg"
  name "Drone"
  desc "Local-first scientific research workbench built on the Pi coding agent"
  homepage "https://github.com/Gyoungwe/Drone"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura
  depends_on arch: :arm64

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
