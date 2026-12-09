cask "alerto" do
  version "2.5.1"
  sha256 "03ba2838f62f3ef6c248f1586ea8bb3f144d3eb72843779936bb18f85b8d5f4d"

  url "https://github.com/thongntit/alerto/releases/download/v#{version}/Alerto-#{version}.dmg"
  name "Alerto"
  desc "Menu bar monitor for AI coding agents and usage"
  homepage "https://github.com/thongntit/alerto"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Alerto.app"
end
