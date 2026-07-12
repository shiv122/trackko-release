cask "trackko" do
  arch arm: "aarch64", intel: "x64"

  version "0.0.1"
  sha256 arm:   "32c1d92000825a4c8a230bb389cc735cbb0f23c14ba5adbd1a5ff7846d211855",
         intel: "d4d3fe6b87d048ff5074a5fa416945eff2408d99c22bcab52ad582372cbdfe8e"

  url "https://github.com/shiv122/trackko-release/releases/download/v#{version}/Trackko_#{version}_#{arch}.dmg"
  name "Trackko"
  desc "Employee time tracking with activity insights and screenshots"
  homepage "https://trackko-backend.kloudspin.com"

  depends_on macos: ">= :catalina"

  app "Trackko.app"

  zap trash: [
    "~/Library/Application Support/com.trackko.app",
    "~/Library/Caches/com.trackko.app",
    "~/Library/Preferences/com.trackko.app.plist",
    "~/Library/Saved Application State/com.trackko.app.savedState",
  ]
end
