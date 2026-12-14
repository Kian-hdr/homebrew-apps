# typed: strict
# frozen_string_literal: true

cask "aspectary" do
  version "0.2.36"
  sha256 "64dcd61f1a609b0195766462f8123811599ea20877d9c796f3fce83b89f8baab"

  url "https://github.com/Kian-hdr/Aspectary/releases/download/v#{version}/Aspectary-#{version}-arm64.dmg"
  name "Aspectary"
  desc "Correct stretched projector output from a MacBook"
  homepage "https://github.com/Kian-hdr/Aspectary"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Aspectary.app"
end
