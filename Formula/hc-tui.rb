class HcTui < Formula
  desc "Terminal interface for Herdr Core"
  homepage "https://github.com/thongntit/herdr-core-tui"
  url "https://github.com/thongntit/herdr-core-tui/releases/download/hc-tui-29aa6eec7943/hc-tui-macos-arm64.tar.gz"
  version "0.9.7"
  sha256 "39e5d30dd161a65ba9b900551f0174740a1f3acca4e4a00d20119b6524a94475"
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
