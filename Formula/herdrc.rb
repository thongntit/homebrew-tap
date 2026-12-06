class Herdrc < Formula
  desc "Terminal interface for Herdr Core and Classic"
  homepage "https://github.com/thongntit/herdr-core-tui"
  url "https://github.com/thongntit/herdr-core-tui/releases/download/herdrc-95bb8497229e/herdrc-macos-arm64.tar.gz"
  version "0.9.5"
  sha256 "e129ace0b04649e27b0138ef391d611b045f2be5da653ee2c6fe8a8c44936b00"
  license "Apache-2.0"
  revision 1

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
