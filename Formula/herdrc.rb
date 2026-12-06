class Herdrc < Formula
  desc "Terminal interface for Herdr Core and Classic"
  homepage "https://github.com/thongntit/herdr-core-tui"
  url "https://github.com/thongntit/herdr-core-tui/releases/download/herdrc-2c5b75a63fb9/herdrc-macos-arm64.tar.gz"
  version "0.9.5"
  sha256 "cf60619c30d9dd129b4c2e5fec7780b68f0c84bfed7f07318ba1a674406c6edf"
  license "Apache-2.0"
  revision 2

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "herdrc"
    pkgshare.install "LICENSE"
  end

  test do
    assert_match "herdrc #{version}", shell_output("#{bin}/herdrc --version")
  end
end
