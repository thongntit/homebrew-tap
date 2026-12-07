cask "linkpilot" do
  version "0.1.0,543d165a1925"
  sha256 "4ae92f00abb621c17c44e7df49e2166ca3e39e4e105e007d7fb92e0fb734770e"

  url "https://github.com/thongntit/linkpilot/releases/download/linkpilot-#{version.csv.second}/LinkPilot-macos-arm64.zip"
  name "LinkPilot"
  desc "Route links to Chrome profiles"
  homepage "https://github.com/thongntit/linkpilot"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "LinkPilot.app"
end
