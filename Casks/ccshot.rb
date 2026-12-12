cask "ccshot" do
  version "0.11.0,13"
  sha256 "063564e46b66d9ce0807371737317b07712b144db152ac906b55e0edc05389d4"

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
