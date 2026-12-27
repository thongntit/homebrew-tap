class HcTui < Formula
  desc "Terminal interface for Herdr Core"
  homepage "https://github.com/thongntit/herdr-core-tui"
  url "https://github.com/thongntit/herdr-core-tui/releases/download/hc-tui-37a3a3504d14/hc-tui-macos-arm64.tar.gz"
  version "0.9.11"
  sha256 "dd327e8cabc7e8e46e59d00ba1603fa05a38e0b3d2751a3c35dd4ce8097e6a9e"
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
