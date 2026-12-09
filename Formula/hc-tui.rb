class HcTui < Formula
  desc "Terminal interface for Herdr Core and Classic"
  homepage "https://github.com/thongntit/herdr-core-tui"
  url "https://github.com/thongntit/herdr-core-tui/releases/download/hc-tui-f0434b80066c/hc-tui-macos-arm64.tar.gz"
  version "0.9.5"
  sha256 "95c30f86109d9c14a59b7e342a52e5856146f72a6c750bedb8d3620447b55dbf"
  license "Apache-2.0"
  revision 5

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
