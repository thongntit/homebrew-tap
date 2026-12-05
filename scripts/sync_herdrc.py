"""Pin the Homebrew formula to the latest published herdrc binary."""

import base64
import json
from pathlib import Path
import re
import subprocess
import tomllib

PROJECT = "thongntit/herdr-core-tui"
ARCHIVE = "herdrc-macos-arm64.tar.gz"
FORMULA = Path(__file__).resolve().parents[1] / "Formula" / "herdrc.rb"


def api(path, *args):
    return json.loads(
        subprocess.check_output(["gh", "api", f"repos/{PROJECT}/{path}", *args], text=True)
    )


def main():
    release = api("releases/latest")
    tag = release["tag_name"]
    if not re.fullmatch(r"herdrc-[0-9a-f]{12}", tag) or release["draft"] or release["prerelease"]:
        raise ValueError(f"Unexpected release tag {tag!r}")
    asset = next(asset for asset in release["assets"] if asset["name"] == ARCHIVE)
    digest = asset["digest"]
    if not re.fullmatch(r"sha256:[0-9a-f]{64}", digest or ""):
        raise ValueError(f"The release has no SHA-256 digest for {ARCHIVE}")

    previous = FORMULA.read_text() if FORMULA.exists() else ""
    url = f"https://github.com/{PROJECT}/releases/download/{tag}/{ARCHIVE}"
    checksum = digest.removeprefix("sha256:")
    if f'url "{url}"' in previous:
        if f'sha256 "{checksum}"' not in previous:
            raise ValueError(f"Published archive changed under {tag}")
        return

    manifest = api("contents/Cargo.toml", "-f", f"ref={tag}", "--method", "GET")
    version = tomllib.loads(base64.b64decode(manifest["content"]).decode())["package"]["version"]
    if not re.fullmatch(r"\d+\.\d+\.\d+", version):
        raise ValueError(f"Unexpected binary version {version!r}")
    revision = ""
    if f'version "{version}"' in previous:
        old_revision = re.search(r"^  revision (\d+)$", previous, re.MULTILINE)
        revision = f"  revision {int(old_revision[1]) + 1 if old_revision else 1}\n"

    FORMULA.write_text(f'''class Herdrc < Formula
  desc "Terminal interface for Herdr Core and Classic"
  homepage "https://github.com/{PROJECT}"
  url "{url}"
  version "{version}"
  sha256 "{checksum}"
  license "Apache-2.0"
{revision}
  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "herdrc"
    pkgshare.install "LICENSE"
  end

  test do
    assert_match "herdrc #{{version}}", shell_output("#{{bin}}/herdrc --version")
  end
end
''')


if __name__ == "__main__":
    main()
