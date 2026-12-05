cask "alerto" do
  version "2.5.0"
  sha256 "b08f7deeb39bbe5fcff3bdf1fcb2bfa82f17f60fbbcf50e4356608139e177304"

  url "https://github.com/thongntit/alerto/releases/download/v#{version}/Alerto-#{version}.dmg"
  name "Alerto"
  desc "Menu bar monitor for AI coding agents and usage"
  homepage "https://github.com/thongntit/alerto"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Alerto.app"
end
