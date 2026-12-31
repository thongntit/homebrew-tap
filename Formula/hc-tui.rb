class HcTui < Formula
  desc "Terminal interface for Herdr Core"
  homepage "https://github.com/thongntit/herdr-core-tui"
  url "https://github.com/thongntit/herdr-core-tui/releases/download/hc-tui-8d44981a80f4/hc-tui-macos-arm64.tar.gz"
  version "0.9.13"
  sha256 "f74a4841a1a1087bd80afef47e443cababb6a830a144ddbfe67d65797e37c0a0"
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
