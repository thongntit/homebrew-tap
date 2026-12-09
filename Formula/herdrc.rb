class Herdrc < Formula
  desc "Terminal interface for Herdr Core and Classic"
  homepage "https://github.com/thongntit/herdr-core-tui"
  url "https://github.com/thongntit/herdr-core-tui/releases/download/herdrc-5285f40fbeaa/herdrc-macos-arm64.tar.gz"
  version "0.9.5"
  sha256 "e90b1812df8aa6bf75db4894a59a1bf2f638a37b2512a2155a6b64fa14e766ad"
  license "Apache-2.0"
  revision 4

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
