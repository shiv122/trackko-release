cask "trackko" do
  arch arm: "aarch64", intel: "x64"

  version "0.0.3"
  sha256 arm:   "ea709f9b0aa9e6b217c6234fd1f697752d5ccf357999332464989a886517cf38",
         intel: "a031c357e60cab7d90f96ec1989f2d896940cd586be08f47deb7e493888b570e"

  url "https://github.com/shiv122/trackko-release/releases/download/v#{version}/Trackko_#{version}_#{arch}.dmg"
  name "Trackko"
  desc "Time tracking and activity insights"
  homepage "https://github.com/shiv122/trackko-release"

  depends_on macos: :catalina

  app "Trackko.app"

  zap trash: [
    "~/Library/Application Support/com.trackko.app",
    "~/Library/Caches/com.trackko.app",
    "~/Library/Preferences/com.trackko.app.plist",
    "~/Library/Saved Application State/com.trackko.app.savedState",
  ]
end
