cask "recalld" do
  version "0.1.0"
  sha256 "cdffa352990e0ced4358f68e3aade2335bd9b67c1d302e32a4377d628a9c0900"

  url "https://github.com/amir-jakoby/recalld/releases/download/v#{version}/Recalld-#{version}-arm64.dmg",
      verified: "github.com/amir-jakoby/recalld/"
  name "Recalld"
  desc "Local-first macOS visual & audio memory engine with EN/HE OCR and MCP server"
  homepage "https://github.com/amir-jakoby/recalld"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :golden_gate"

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
