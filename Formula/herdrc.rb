class Herdrc < Formula
  desc "Terminal interface for Herdr Core and Classic"
  homepage "https://github.com/thongntit/herdr-core-tui"
  url "https://github.com/thongntit/herdr-core-tui/releases/download/herdrc-7c625520460f/herdrc-macos-arm64.tar.gz"
  version "0.9.5"
  sha256 "d8da6d3b0faaeedfeec6ac4106eaafd65cf4f122c3bbd5ef59726ece0a90de6d"
  license "Apache-2.0"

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
