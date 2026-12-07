cask "linkpilot" do
  version "0.1.0,7cefe610c04d"
  sha256 "a5b6213b13d3734240f33b3a76463ee61f1399242b2d45da810a90550cdacd4c"

  url "https://github.com/thongntit/linkpilot/releases/download/linkpilot-#{version.csv.second}/LinkPilot-macos-arm64.zip"
  name "LinkPilot"
  desc "Route links to Chrome profiles"
  homepage "https://github.com/thongntit/linkpilot"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "LinkPilot.app"
end
