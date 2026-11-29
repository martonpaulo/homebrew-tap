cask "note-editor" do
  version "0.1.0-beta.1"
  sha256 "9bcbe7499b24a0cad6ecfd5dc9c6a332bd279f4ddcc4e7862691263876a817e4"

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
