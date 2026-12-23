cask "ink-pages" do
  version "0.1.0-beta.3"
  sha256 "71a94118e6ac2cd5d4604b3230d797fd214ff569262cd88087ebcd9fe210b733"

  url "https://github.com/martonpaulo/ink-tools/releases/download/ink-pages-v#{version}/Ink-Pages-#{version}.zip"
  name "Ink Pages"
  desc "Editor for Supernote notes"
  homepage "https://inktools.martonpaulo.com/"

  livecheck do
    url "https://github.com/martonpaulo/ink-tools"
    regex(/^ink-pages-v(\d+(?:\.\d+)+(?:-beta\.\d+)?)$/i)
    strategy :github_releases
  end

  deprecate! date: "2026-12-23", because: "is retired: this last beta stays, and a web version is in development"

  depends_on macos: :tahoe

  app "Ink Pages.app"

  uninstall quit: "com.martonpaulo.inktools.inkpages"

  zap trash: [
    "~/Library/Application Support/com.martonpaulo.inktools.inkpages",
    "~/Library/Application Support/com.martonpaulo.inktools.noteeditor",
    "~/Library/Application Support/Ink Pages",
    "~/Library/Application Support/Note Editor",
    "~/Library/Caches/com.martonpaulo.inktools.inkpages",
    "~/Library/Caches/com.martonpaulo.inktools.noteeditor",
    "~/Library/Preferences/com.martonpaulo.inktools.inkpages.plist",
    "~/Library/Preferences/com.martonpaulo.inktools.noteeditor.plist",
    "~/Library/Saved Application State/com.martonpaulo.inktools.inkpages.savedState",
    "~/Library/Saved Application State/com.martonpaulo.inktools.noteeditor.savedState",
  ]
end
