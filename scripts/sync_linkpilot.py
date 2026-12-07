"""Pin the LinkPilot cask to the latest published Apple Silicon build."""

import base64
import json
from pathlib import Path
import plistlib
import re
import subprocess

PROJECT = "thongntit/linkpilot"
ARCHIVE = "LinkPilot-macos-arm64.zip"
CASK = Path(__file__).resolve().parents[1] / "Casks" / "linkpilot.rb"


def api(path, *, allow_not_found=False):
    result = subprocess.run(
        ["gh", "api", f"repos/{PROJECT}/{path}"], capture_output=True, text=True
    )
    if result.returncode:
        if allow_not_found and "(HTTP 404)" in result.stderr:
            return None
        raise RuntimeError(f"GitHub API request failed for {path}: {result.stderr.strip()}")
    return json.loads(result.stdout)


def main():
    release = api("releases/latest", allow_not_found=not CASK.exists())
    if release is None:
        print("Waiting for the first LinkPilot release")
        return

    tag = release["tag_name"]
    tag_match = re.fullmatch(r"linkpilot-([0-9a-f]{12})", tag)
    if not tag_match or release["draft"] or release["prerelease"]:
        raise ValueError(f"Unexpected LinkPilot release tag {tag!r}")
    short_sha = tag_match[1]

    asset = next((asset for asset in release["assets"] if asset["name"] == ARCHIVE), None)
    if not asset or asset["state"] != "uploaded":
        print(f"{tag} is waiting for {ARCHIVE}")
        return

    digest = asset.get("digest")
    if not re.fullmatch(r"sha256:[0-9a-f]{64}", digest or ""):
        raise ValueError(f"The release has no SHA-256 digest for {ARCHIVE}")
    checksum = digest.removeprefix("sha256:")

    previous = CASK.read_text() if CASK.exists() else ""
    if f',{short_sha}"' in previous:
        if f'sha256 "{checksum}"' not in previous:
            raise ValueError(f"Published archive changed under {tag}")
        return

    manifest = api(f"contents/Info.plist?ref={tag}")
    version = plistlib.loads(base64.b64decode(manifest["content"]))["CFBundleShortVersionString"]
    if not isinstance(version, str) or not re.fullmatch(r"\d+\.\d+\.\d+", version):
        raise ValueError(f"Unexpected LinkPilot app version {version!r}")

    CASK.write_text(f'''cask "linkpilot" do
  version "{version},{short_sha}"
  sha256 "{checksum}"

  url "https://github.com/{PROJECT}/releases/download/linkpilot-#{{version.csv.second}}/{ARCHIVE}"
  name "LinkPilot"
  desc "Route links to Chrome profiles"
  homepage "https://github.com/{PROJECT}"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "LinkPilot.app"
end
''')


if __name__ == "__main__":
    main()
