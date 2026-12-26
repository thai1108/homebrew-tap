cask "lidlight" do
  version "1.1.0"
  sha256 "2f83f14f2c506892bd4606c37b7a502caedc4ff1b3508895e1ed88f86ee1ac61"

  url "https://github.com/thai1108/lidlight/releases/download/v#{version}/LidLight-#{version}.dmg"
  name "LidLight"
  desc "Menu bar app to turn the built-in display off beside an external monitor"
  homepage "https://github.com/thai1108/lidlight"

  auto_updates true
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
