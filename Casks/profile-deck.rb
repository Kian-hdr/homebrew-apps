cask "profile-deck" do
  version "1.0.0"
  sha256 "c0c96791a26b17fb51ac62d8f6c56b2d359847dc26fc143bbb4957f465425de4"

  url "https://github.com/Kian-hdr/profile-deck/releases/download/v#{version}/Profile-Deck-#{version}-arm64.dmg"
  name "Profile Deck"
  desc "Manage separate local profiles for the official ChatGPT and Codex apps"
  homepage "https://github.com/Kian-hdr/profile-deck"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Profile Deck.app"
end
