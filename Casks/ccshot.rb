cask "ccshot" do
  version "0.11.1,14"
  sha256 "55b6b8332cc6df9201a3d1a507f4ea2aa68b1433fb97fc2625eecd8cb5fda3a6"

  url "https://ccshot.net/updates/ccshot-#{version.csv.first}.zip"
  name "ccshot"
  desc "Menu bar screenshot tool that sends one capture to many destinations"
  homepage "https://ccshot.net/"

  livecheck do
    url "https://ccshot.net/updates/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "ccshot.app"
  binary "#{appdir}/ccshot.app/Contents/MacOS/ccshot"

  uninstall quit: "com.river42.ccshot"

  zap trash: [
    "~/Library/Application Support/ccshot",
    "~/Library/Caches/com.river42.ccshot",
    "~/Library/HTTPStorages/com.river42.ccshot",
    "~/Library/Preferences/com.river42.ccshot.plist",
  ]
end
