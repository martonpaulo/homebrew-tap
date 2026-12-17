cask "windowhop" do
  version "3.0.0"
  sha256 "bb7bb0fee7990d8919b5c5809088bffa64be5a5da9181e8315e2cbd8cd249cce"

  url "https://github.com/martonpaulo/windowhop/releases/download/v#{version}/WindowHop-#{version}.dmg"
  name "WindowHop"
  desc "Window switcher that gives every window its own tile"
  homepage "https://windowhop.martonpaulo.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "WindowHop.app"

  uninstall quit: "com.martonpaulo.windowhop"

  zap trash: [
    "~/Library/Caches/com.martonpaulo.windowhop",
    "~/Library/Caches/com.perso.windowhop",
    "~/Library/HTTPStorages/com.martonpaulo.windowhop",
    "~/Library/HTTPStorages/com.martonpaulo.windowhop.binarycookies",
    "~/Library/HTTPStorages/com.perso.windowhop",
    "~/Library/HTTPStorages/com.perso.windowhop.binarycookies",
    "~/Library/Preferences/com.martonpaulo.windowhop.plist",
    "~/Library/Preferences/com.perso.windowhop.plist",
  ]
end
