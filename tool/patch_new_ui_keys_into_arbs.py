#!/usr/bin/env python3
"""Merge the six new UI string keys into each locale ARB without rebuilding from English."""
from __future__ import annotations

import json
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
L10N = ROOT / "lib" / "l10n"
BUNDLE = L10N / "translations" / "new_ui_keys_by_locale.json"

KEYS = [
    "contactAvatarSize",
    "contactAvatarSizeSubtitle",
    "recentsAvatarSize",
    "recentsAvatarSizeSubtitle",
    "openDialpadOnLaunch",
    "openDialpadOnLaunchSubtitle",
]


def tag_to_filename(tag: str) -> str:
    return f"app_{tag.replace('-', '_')}.arb"


def main() -> int:
    bundle = json.loads(BUNDLE.read_text(encoding="utf-8"))
    for tag, vals in sorted(bundle.items()):
        if not isinstance(vals, dict):
            continue
        path = L10N / tag_to_filename(tag)
        if not path.exists():
            continue
        data = json.loads(path.read_text(encoding="utf-8"))
        for k in KEYS:
            if k in vals:
                data[k] = vals[k]
        path.write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
        print(f"Patched {path.name}")

    trans_dir = L10N / "translations"
    for tag, vals in bundle.items():
        if not isinstance(vals, dict):
            continue
        jpath = trans_dir / f"{tag}.json"
        if not jpath.exists():
            continue
        data = json.loads(jpath.read_text(encoding="utf-8"))
        for k in KEYS:
            if k in vals:
                data[k] = vals[k]
        jpath.write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")

    print("Run: flutter gen-l10n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())