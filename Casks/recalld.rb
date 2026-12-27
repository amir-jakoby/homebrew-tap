cask "recalld" do
  version "0.1.8"
  sha256 "c86a9971bc139164662de86c9fee4b3ea0b65cef40fb7782dfafa7b97a51895c"

  url "https://github.com/amir-jakoby/recalld/releases/download/v#{version}/Recalld-#{version}-arm64.dmg"
  name "Recalld"
  desc "Local-first macOS visual & audio memory engine with EN/HE OCR and MCP server"
  homepage "https://github.com/amir-jakoby/recalld"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Recalld.app"
  binary "#{appdir}/Recalld.app/Contents/Helpers/recalld"

  zap trash: [
    "~/Library/Application Support/recalld.noindex",
    "~/Library/Caches/com.amirjakoby.recalld",
    "~/Library/Preferences/com.amirjakoby.recalld.plist",
  ]

  caveats <<~EOS
    Recalld installs both:
      - /Applications/Recalld.app (menu bar app + ⌥⇧Space HUD)
      - `recalld` CLI & 13-tool read-only stdio MCP server on your PATH

    After launching Recalld.app, grant Screen Recording and Accessibility
    permissions in System Settings and click "Start Capture" in the menu bar.

    Optional on-device models (~3.4 GB: Hebrew OCR, WhisperKit HE/EN, SpeakerKit):
      /Applications/Recalld.app/Contents/Resources/fetch-models.sh --prod
  EOS
end
