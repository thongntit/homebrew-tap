"""Pin the Alerto cask to the latest published stable DMG."""

import json
from pathlib import Path
import re
import subprocess

PROJECT = "thongntit/alerto"
CASK = Path(__file__).resolve().parents[1] / "Casks" / "alerto.rb"


def main():
    release = json.loads(
        subprocess.check_output(["gh", "api", f"repos/{PROJECT}/releases/latest"], text=True)
    )
    tag = release["tag_name"]
    if not re.fullmatch(r"v\d+\.\d+\.\d+", tag) or release["draft"] or release["prerelease"]:
        raise ValueError(f"Unexpected Alerto release tag {tag!r}")

    version = tag.removeprefix("v")
    name = f"Alerto-{version}.dmg"
    asset = next((asset for asset in release["assets"] if asset["name"] == name), None)
    if not asset or asset["state"] != "uploaded":
        print(f"{tag} is waiting for {name}")
        return

    digest = asset["digest"]
    if not re.fullmatch(r"sha256:[0-9a-f]{64}", digest or ""):
        raise ValueError(f"The release has no SHA-256 digest for {name}")

    checksum = digest.removeprefix("sha256:")
    previous = CASK.read_text() if CASK.exists() else ""
    if f'version "{version}"' in previous and f'sha256 "{checksum}"' not in previous:
        raise ValueError(f"Published DMG changed under {tag}")

    CASK.write_text(f'''cask "alerto" do
  version "{version}"
  sha256 "{checksum}"

  url "https://github.com/{PROJECT}/releases/download/v#{{version}}/Alerto-#{{version}}.dmg"
  name "Alerto"
  desc "Menu bar monitor for AI coding agents and usage"
  homepage "https://github.com/{PROJECT}"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Alerto.app"
end
''')


if __name__ == "__main__":
    main()
