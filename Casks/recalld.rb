# frozen_string_literal: true

cask "recalld" do
  version "0.1.16"
  sha256 "25feb2f2e41892d326defd1c9fab84a1a0bb2ac33cbb09a80ffba2883573db20"

  url "https://github.com/amir-jakoby/recalld/releases/download/v#{version}/Recalld-#{version}-arm64.dmg"
  name "Recalld"
  desc "Searchable screen and meeting history with English and Hebrew OCR and MCP"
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
      - `recalld` CLI & 14-tool read-only stdio MCP server on your PATH

    Optional meeting follow-ups are off by default. For setup and privacy details, see
    https://github.com/amir-jakoby/recalld/blob/v#{version}/docs/MEETING_AUTOMATIONS.md

    After launching Recalld.app, grant Screen Recording and Accessibility
    permissions in System Settings and click "Start Capture" in the menu bar.

    Optional on-device models (~3.4 GB: Hebrew OCR, WhisperKit HE/EN, SpeakerKit):
      /Applications/Recalld.app/Contents/Resources/fetch-models.sh --prod
  EOS
end
