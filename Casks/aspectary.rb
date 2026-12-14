# typed: strict
# frozen_string_literal: true

cask "aspectary" do
  version "0.2.37"
  sha256 "4b9b4329b536fd5c596608c57dcb9ca744ae2fccb26ea76a637036e6cb7a8406"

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
