cask "trackko" do
  arch arm: "aarch64", intel: "x64"

  version "0.0.1"
  sha256 :no_check # pinned per-arch by CI on each release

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
