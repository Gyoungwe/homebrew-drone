cask "drone" do
  arch arm: "arm64", intel: "x64"

  version "0.39.2"
  sha256 arm:   "acbb7f7b31297b4abd612b250ac8f6a290119b4954cb98eb238b49f69b66ffe6",
         intel: "d829c768afb7e2fcfa9d231bf4754e6334771591458fc867d0e76a6831cd2193"

  url "https://github.com/Gyoungwe/Drone/releases/download/v#{version}/drone-mac-#{arch}.dmg"
  name "Drone"
  desc "Local-first scientific research workbench built on the Pi coding agent"
  homepage "https://github.com/Gyoungwe/Drone"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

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
