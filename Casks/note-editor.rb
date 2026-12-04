cask "note-editor" do
  version "0.1.0-beta.2"
  sha256 "af245369e3ec9220220c9f28080cee2e764aa37573f1c66c9998ab7c37151662"

  url "https://github.com/martonpaulo/ink-tools/releases/download/note-editor-v#{version}/Note-Editor-#{version}.zip"
  name "Note Editor"
  desc "Editor for Supernote notebooks, page by page"
  homepage "https://inktools.martonpaulo.com/"

  livecheck do
    url "https://github.com/martonpaulo/ink-tools"
    regex(/^note-editor-v(\d+(?:\.\d+)+(?:-beta\.\d+)?)$/i)
    strategy :github_releases
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Note Editor.app"

  uninstall quit: "com.martonpaulo.inktools.noteeditor"

  zap trash: [
    "~/Library/Application Support/com.martonpaulo.inktools.noteeditor",
    "~/Library/Application Support/Note Editor",
    "~/Library/Caches/com.martonpaulo.inktools.noteeditor",
    "~/Library/Preferences/com.martonpaulo.inktools.noteeditor.plist",
    "~/Library/Saved Application State/com.martonpaulo.inktools.noteeditor.savedState",
  ]
end
