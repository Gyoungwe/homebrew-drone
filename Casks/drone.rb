cask "drone" do
  arch arm: "arm64", intel: "x64"

  version "0.39.4"
  sha256 arm:   "12562ac07983975d9953e8feb68452b87d001a36e74b7aa10b78ab1808f3887f",
         intel: "1782bae8d7e0dc889c482f26ce875ee49d5d3652f36d3d5d1e5050454df63189"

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
