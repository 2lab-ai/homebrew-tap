#!/usr/bin/env python3
"""Render one Islands cask from the exact three archives and SHA256SUMS for a release."""

import argparse
import hashlib
import re
import subprocess
import tempfile
from pathlib import Path

CASKS = Path(__file__).resolve().parents[1] / "Casks"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--tag", required=True)
    parser.add_argument("--assets", required=True, type=Path)
    parser.add_argument("--output-dir", type=Path, default=CASKS)
    args = parser.parse_args()

    if match := re.fullmatch(r"v([0-9]+\.[0-9]+\.[0-9]+)", args.tag):
        name, version = "llmux-islands.rb", match[1]
    elif match := re.fullmatch(r"preview-([0-9]{4}-[0-9]{2}-[0-9]{2}-[0-9]{4})-[0-9a-f]{12}", args.tag):
        name, version = "llmux-islands-preview.rb", match[1].replace("-", ".")
    else:
        parser.error("invalid llmux release tag")

    archives = {
        "@SHA@": f"LlmuxIslands-{version}.zip",
        "@SHA_LINUX_AARCH64@": "llmux-islands-linux-aarch64.tar.gz",
        "@SHA_LINUX_X86_64@": "llmux-islands-linux-x86_64.tar.gz",
    }
    text = (CASKS / f"{name}.tmpl").read_text()
    text = text.replace("@VERSION@", version).replace("@TAG@", args.tag)
    sums = (args.assets / "SHA256SUMS").read_text().splitlines()
    for token, filename in archives.items():
        if token not in text:
            parser.error(f"template is missing {token}")
        path = args.assets / filename
        if not path.is_file() or not path.stat().st_size:
            parser.error(f"missing or empty archive {filename}")
        digest = hashlib.sha256(path.read_bytes()).hexdigest()
        entries = [line for line in sums if line.endswith(f"  {filename}")]
        if entries != [f"{digest}  {filename}"]:
            parser.error(f"missing, duplicate or incorrect SHA256SUMS entry for {filename}")
        text = text.replace(token, digest)
    if re.search(r"@[A-Z0-9_]+@", text):
        parser.error("unresolved template token")

    # A partial release must leave the previous cask intact.
    with tempfile.TemporaryDirectory(dir=args.output_dir) as temp:
        staged = Path(temp) / name
        staged.write_text(text)
        subprocess.run(["ruby", "-c", staged], check=True)
        staged.replace(args.output_dir / name)


if __name__ == "__main__":
    main()
