class HcTui < Formula
  desc "Terminal interface for Herdr Core and Classic"
  homepage "https://github.com/thongntit/herdr-core-tui"
  url "https://github.com/thongntit/herdr-core-tui/releases/download/hc-tui-7a66acb13379/hc-tui-macos-arm64.tar.gz"
  version "0.9.5"
  sha256 "1da2988009f899c1adbcee432469e21eb2ea89894086a9b4129a32ccaa9e138b"
  license "Apache-2.0"
  revision 6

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
