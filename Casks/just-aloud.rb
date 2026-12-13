# frozen_string_literal: true

cask "just-aloud" do
  version "1.1.1"
  sha256 "d7b966f5d5915c12e38d8f5129d5aab6f3e790c83a200e6473c65a2616fcca66"

  url "https://github.com/Kian-hdr/just-aloud/releases/download/just-aloud-v#{version}/Just-Aloud-#{version}.dmg"
  name "Just Aloud"
  desc "Read selected text aloud with playback controls"
  homepage "https://github.com/Kian-hdr/just-aloud"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Just Aloud.app"

  uninstall quit: "space.exlumina.justaloud"

  zap trash: [
    "~/.config/just-aloud",
    "~/.local/bin/just-aloud",
    "~/.local/bin/just-aloud-audio",
    "~/.local/bin/just-aloud-install-local",
    "~/.local/bin/just-aloud-normalize.py",
    "~/.local/bin/just-aloud-tts-server.py",
    "~/.local/bin/just-aloud-uninstall",
    "~/.local/share/just-aloud",
    "~/Library/Preferences/space.exlumina.justaloud.plist",
    "~/Library/Saved Application State/space.exlumina.justaloud.savedState",
    "~/Library/Services/Speak Selection with Just Aloud.workflow",
  ]
end
