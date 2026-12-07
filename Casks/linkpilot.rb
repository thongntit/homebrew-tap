cask "linkpilot" do
  version "0.1.0,374ca94bf0cf"
  sha256 "d8a74aeafd7425ae6c293f68f8a238bdf79572c8743fee0670d0bf6d1cbd1904"

  url "https://github.com/thongntit/linkpilot/releases/download/linkpilot-#{version.csv.second}/LinkPilot-macos-arm64.zip"
  name "LinkPilot"
  desc "Route links to Chrome profiles"
  homepage "https://github.com/thongntit/linkpilot"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "LinkPilot.app"
end
