cask "leve" do
  version "0.3.2"
  sha256 "b15b81242f6987a22a699bde3e90330bcd9ac1bb64485bf299f1a443aaf99881"

  url "https://github.com/martonpaulo/leve/releases/download/v#{version}/Leve-#{version}.dmg"
  name "Leve"
  desc "Menu bar clock for today's time and events"
  homepage "https://leve.martonpaulo.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Leve.app"

  uninstall quit: "com.martonpaulo.leve"

  zap trash: [
    "~/Library/Caches/com.martonpaulo.leve",
    "~/Library/HTTPStorages/com.martonpaulo.leve",
    "~/Library/HTTPStorages/com.martonpaulo.leve.binarycookies",
    "~/Library/Preferences/com.martonpaulo.leve.plist",
  ]
end
