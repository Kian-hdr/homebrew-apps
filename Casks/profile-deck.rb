cask "profile-deck" do
  version "0.3.0"
  sha256 "4d86868e5ad962d34593257cd05bc671a7b3930b2ea10e3edaf8ece07745fdea"

  url "https://github.com/Kian-hdr/profile-deck/releases/download/v#{version}/Profile-Deck-#{version}-arm64.dmg"
  name "Profile Deck"
  desc "Manage separate local profiles for the official ChatGPT and Codex apps"
  homepage "https://github.com/Kian-hdr/profile-deck"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Profile Deck.app"
end
