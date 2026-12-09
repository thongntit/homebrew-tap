"""Pin the Homebrew formula to the latest published hc-tui binary."""

import base64
import json
from pathlib import Path
import re
import subprocess
import tomllib

PROJECT = "thongntit/herdr-core-tui"
ARCHIVE = "hc-tui-macos-arm64.tar.gz"
OLD_FORMULA = Path(__file__).resolve().parents[1] / "Formula" / "herdrc.rb"
FORMULA = Path(__file__).resolve().parents[1] / "Formula" / "hc-tui.rb"
RENAMES = Path(__file__).resolve().parents[1] / "formula_renames.json"


def api(path):
    return json.loads(
        subprocess.check_output(["gh", "api", f"repos/{PROJECT}/{path}"], text=True)
    )


def write_formula(version, tag, checksum, revision):
    revision_section = f"  revision {revision}\n\n" if revision is not None else "\n"
    url = f"https://github.com/{PROJECT}/releases/download/{tag}/{ARCHIVE}"
    FORMULA.write_text(f'''class HcTui < Formula
  desc "Terminal interface for Herdr Core and Classic"
  homepage "https://github.com/{PROJECT}"
  url "{url}"
  version "{version}"
  sha256 "{checksum}"
  license "Apache-2.0"
{revision_section}  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "hc-tui"
    bin.install_symlink "hc-tui" => "herdrc"
    pkgshare.install "LICENSE"
  end

  test do
    assert_match "hc-tui #{{version}}", shell_output("#{{bin}}/hc-tui --version")
    assert_match "hc-tui #{{version}}", shell_output("#{{bin}}/herdrc --version")
  end
end
''')


def main():
    release = api("releases/latest")
    tag = release["tag_name"]
    if re.fullmatch(r"herdrc-[0-9a-f]{12}", tag) and not FORMULA.exists():
        print(f"Waiting for an hc-tui release (latest release is {tag})")
        return
    if not re.fullmatch(r"hc-tui-[0-9a-f]{12}", tag) or release["draft"] or release["prerelease"]:
        raise ValueError(f"Unexpected release tag {tag!r}")

    asset = next((asset for asset in release["assets"] if asset["name"] == ARCHIVE), None)
    if not asset or asset.get("state") != "uploaded":
        raise ValueError(f"The release has no uploaded {ARCHIVE}")
    digest = asset.get("digest")
    if not re.fullmatch(r"sha256:[0-9a-f]{64}", digest or ""):
        raise ValueError(f"The release has no SHA-256 digest for {ARCHIVE}")
    checksum = digest.removeprefix("sha256:")

    previous_path = FORMULA if FORMULA.exists() else OLD_FORMULA
    previous = previous_path.read_text() if previous_path.exists() else ""
    url = f"https://github.com/{PROJECT}/releases/download/{tag}/{ARCHIVE}"
    if f'url "{url}"' in previous:
        if f'sha256 "{checksum}"' not in previous:
            raise ValueError(f"Published archive changed under {tag}")
    else:
        manifest = api(f"contents/Cargo.toml?ref={tag}")
        version = tomllib.loads(base64.b64decode(manifest["content"]).decode())["package"]["version"]
        if not re.fullmatch(r"\d+\.\d+\.\d+", version):
            raise ValueError(f"Unexpected binary version {version!r}")

        revision = None
        if f'version "{version}"' in previous:
            old_revision = re.search(r"^  revision (\d+)$", previous, re.MULTILINE)
            revision = int(old_revision[1]) + 1 if old_revision else 1
        write_formula(version, tag, checksum, revision)

    renames = json.loads(RENAMES.read_text()) if RENAMES.exists() else {}
    if renames.get("herdrc") != "hc-tui":
        renames["herdrc"] = "hc-tui"
        RENAMES.write_text(json.dumps(renames, indent=2) + "\n")
    OLD_FORMULA.unlink(missing_ok=True)


if __name__ == "__main__":
    main()
