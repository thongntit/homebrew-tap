class HcTui < Formula
  desc "Terminal interface for Herdr Core"
  homepage "https://github.com/thongntit/herdr-core-tui"
  url "https://github.com/thongntit/herdr-core-tui/releases/download/hc-tui-2a220b42ac6c/hc-tui-macos-arm64.tar.gz"
  version "0.9.12"
  sha256 "330c2f33d43b1c1fb84adcd9a49f7a599eb51279c16fdd12b77606f8eca72534"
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
