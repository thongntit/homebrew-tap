class HcTui < Formula
  desc "Terminal interface for Herdr Core"
  homepage "https://github.com/thongntit/herdr-core-tui"
  url "https://github.com/thongntit/herdr-core-tui/releases/download/hc-tui-d465afe1fd6e/hc-tui-macos-arm64.tar.gz"
  version "0.9.9"
  sha256 "da3593f392ae381a9c8c97730fde20551c6e26625423c5ad439ea5fb45bb82a6"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "hc-tui"
    bin.install_symlink "hc-tui" => "herdrc"
    pkgshare.install "LICENSE"
  end

  test do
    assert_match "hc-tui #{version}", shell_output("#{bin}/hc-tui --version")
    assert_match "hc-tui #{version}", shell_output("#{bin}/herdrc --version")
  end
end
