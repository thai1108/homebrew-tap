cask "lidlight" do
  version "1.0.0"
  sha256 "69343f93e048b13c4804eda9205d840a2a6eb15d6aa52eb2c4e2f75238bb4dd8"

  url "https://github.com/thai1108/lidlight/releases/download/v#{version}/LidLight-#{version}.dmg"
  name "LidLight"
  desc "Menu bar app to turn the built-in display off beside an external monitor"
  homepage "https://github.com/thai1108/lidlight"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "LidLight.app"

  uninstall quit: "vn.id.thainv.lidlight"

  zap trash: [
    "~/Library/Application Support/LidLight",
    "~/Library/Logs/LidLight",
    "~/Library/Preferences/vn.id.thainv.lidlight.plist",
  ]
end
