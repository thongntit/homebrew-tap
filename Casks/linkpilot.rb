cask "linkpilot" do
  version "0.1.0,15817832bb3e"
  sha256 "274d8736fead9692c37391ede12189d75bfd30053f3d30109b56e76d50fcf64d"

  url "https://github.com/thongntit/linkpilot/releases/download/linkpilot-#{version.csv.second}/LinkPilot-macos-arm64.zip"
  name "LinkPilot"
  desc "Route links to Chrome profiles"
  homepage "https://github.com/thongntit/linkpilot"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "LinkPilot.app"
end
