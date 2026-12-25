cask "syviora" do
  arch arm: "arm64"

  version "1.1.1,12"
  sha256 "0843b98299733b9c93b0b65f8f454a829847214f9f0ee7d041706201e6ead8c4"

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
