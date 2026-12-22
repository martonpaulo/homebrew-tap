cask "leve" do
  version "0.4.0"
  sha256 "bec1a54e53d42d95598b78034fd6972f810f3c956614839c6c671803d45b979c"

  url "https://github.com/martonpaulo/leve/releases/download/v#{version}/Leve-#{version}.dmg"
  name "Leve"
  desc "Menu bar clock for today's time and events"
  homepage "https://leve.martonpaulo.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Leve.app"

  uninstall quit: "com.martonpaulo.leve"

  zap trash: [
    "~/Library/Caches/com.martonpaulo.leve",
    "~/Library/HTTPStorages/com.martonpaulo.leve",
    "~/Library/HTTPStorages/com.martonpaulo.leve.binarycookies",
    "~/Library/Preferences/com.martonpaulo.leve.plist",
  ]
end
