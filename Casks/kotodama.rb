cask "kotodama" do
  version "0.1.13"
  sha256 "6a86e73ed37623d145d77001b860620968cdc55b89acf1684e64201e857ffe17"

  url "https://github.com/kojikono/kotodama/releases/download/v#{version}/kotodama-v#{version}-arm64.dmg"
  name "kotodama"
  desc "Local Whisper voice input as a menu bar app"
  homepage "https://github.com/kojikono/kotodama"

  # Apple Silicon only; matches minimumSystemVersion 12.0 in tauri.conf.json.
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "kotodama.app"

  # Unsigned build: strip the Gatekeeper quarantine so it launches without the
  # right-click "Open" workaround.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/kotodama.app"],
                   sudo: false
  end

  zap trash: "~/Library/Application Support/com.konokoji.kotodama"
end
