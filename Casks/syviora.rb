cask "syviora" do
  arch arm: "arm64"

  version "1.1.0,11"
  sha256 "5b1f512b201143ace437f597eeb089819b88873afd05c8348e2a3928ea3c5ae3"

  url "https://github.com/Arconath/syviora-releases/releases/download/v#{version.csv.first}/Syviora-#{version.csv.first}-#{version.csv.second}-#{arch}.dmg",
      verified: "github.com/Arconath/syviora-releases/"
  name "Syviora"
  desc "Local-first native macOS control plane for AI, MCP, and developer configs"
  homepage "https://syviora.com/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "Syviora.app"

  # Zap removes only Syviora's own preferences and caches, never user tool configs.
  zap trash: [
    "~/Library/Caches/com.arconath.syviora",
    "~/Library/Preferences/com.arconath.syviora.plist",
    "~/Library/Saved Application State/com.arconath.syviora.savedState",
  ]
end
