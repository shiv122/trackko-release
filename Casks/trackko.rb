cask "trackko" do
  arch arm: "aarch64", intel: "x64"

  version "0.0.2"
  sha256 arm:   "5340d41b7584a7484849044022fd71724b2722e47db2a999604e2214879f63f7",
         intel: "06f5498373b75f75e44801f52cd909678c63e7110c4db9c23cbe35326db20823"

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
