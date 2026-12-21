cask "alerto" do
  version "2.6.1"
  sha256 "6de5423d4825741969ef824671a4ebda17c6619db54f483282050e4bcfeb1032"

  url "https://github.com/thongntit/alerto/releases/download/v#{version}/Alerto-#{version}.dmg"
  name "Alerto"
  desc "Menu bar monitor for AI coding agents and usage"
  homepage "https://github.com/thongntit/alerto"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Alerto.app"
end
