cask "syviora" do
  arch arm: "arm64"

  version "1.0.0,9"
  sha256 "f26d3ab3b36c9f4dc223bf243ddcf9a07c26e3a0b9edbf0c646cab5d5bcca389"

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
