cask "disk-cleaner" do
  version "1.2.1"
  sha256 "e2a71e02a649ccd6fb3ca4190e3077b99ba86097adfefea76b14915d255a08e3"

  url "https://github.com/thai1108/disk-cleaner/releases/download/v#{version}/DiskCleaner-#{version}.dmg"
  name "Disk Cleaner"
  desc "Disk space analyzer and cleaner"
  homepage "https://github.com/thai1108/disk-cleaner"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Disk Cleaner.app"

  zap trash: [
    "~/Library/Preferences/vn.id.thainv.diskcleaner.plist",
    "~/Library/Saved Application State/vn.id.thainv.diskcleaner.savedState",
  ]
end
