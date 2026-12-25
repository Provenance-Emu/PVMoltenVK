#!/usr/bin/env python3
"""Materialize a native-toolchain input from this release, independently of Xcode."""
import argparse
import hashlib
import json
from pathlib import Path
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parent
ARTIFACTS = json.loads((ROOT / "artifacts.json").read_text())


def stage(name):
    item = ARTIFACTS[name]
    output = ROOT / item["path"]
    output.parent.mkdir(parents=True, exist_ok=True)
    if output.is_dir() and (output / ".checksum").is_file() and (output / ".checksum").read_text() == item["sha256"]:
        return output
    with tempfile.TemporaryDirectory(dir=output.parent) as temp:
        archive = Path(temp) / "package.zip"
        subprocess.run(["curl", "--fail", "--location", "--retry", "3", "--silent", "--show-error",
                        item["url"], "-o", archive], check=True)
        if hashlib.sha256(archive.read_bytes()).hexdigest() != item["sha256"]:
            raise ValueError(f"unexpected checksum for {name}")
        subprocess.run(["ditto", "-xk", archive, temp], check=True)
        folder, = Path(temp).glob("*.xcframework")
        (folder / ".checksum").write_text(item["sha256"])
        try:
            folder.rename(output)
        except OSError:
            if not (output / ".checksum").is_file() or (output / ".checksum").read_text() != item["sha256"]:
                raise
    return output


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("artifact", choices=sorted(ARTIFACTS))
    print(stage(parser.parse_args().artifact))
