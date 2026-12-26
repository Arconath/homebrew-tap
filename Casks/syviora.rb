cask "syviora" do
  arch arm: "arm64"

  version "1.2.0,13"
  sha256 "5998a92651c3bb5f5d69299ba1f4338557859d6ea886980fb208288b0f181446"

  url "https://github.com/Arconath/syviora-releases/releases/download/v#{version.csv.first}/Syviora-#{version.csv.first}-#{version.csv.second}-#{arch}.dmg",
      verified: "github.com/Arconath/syviora-releases/"
  name "Syviora"
  desc "Edit AI coding tool settings, MCP servers, rules and skills"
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
