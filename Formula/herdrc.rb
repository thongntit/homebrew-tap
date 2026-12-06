class Herdrc < Formula
  desc "Terminal interface for Herdr Core and Classic"
  homepage "https://github.com/thongntit/herdr-core-tui"
  url "https://github.com/thongntit/herdr-core-tui/releases/download/herdrc-d58a69709240/herdrc-macos-arm64.tar.gz"
  version "0.9.5"
  sha256 "7aec90fb1f0147a46fcac9825087d7c155fa998817b234c26905efa0a8ba2a59"
  license "Apache-2.0"
  revision 3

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
