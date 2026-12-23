cask "alerto" do
  version "2.6.2"
  sha256 "3e0b59221a370256d790d650b7b2dc7dfba750152d01b5f9f86188bb40fd6868"

  url "https://github.com/thongntit/alerto/releases/download/v#{version}/Alerto-#{version}.dmg"
  name "Alerto"
  desc "Menu bar monitor for AI coding agents and usage"
  homepage "https://github.com/thongntit/alerto"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Alerto.app"
end
