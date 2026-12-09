#!/usr/bin/env python3
"""Merge curated offline strings into new_ui_keys bundle (no external API)."""
from __future__ import annotations

import json
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
L10N = ROOT / "lib" / "l10n"
TRANS = L10N / "translations"
BUNDLE = TRANS / "new_ui_keys_by_locale.json"
OVERRIDES = TRANS / "new_ui_keys_offline_overrides.json"

KEYS = [
    "contactAvatarSize",
    "contactAvatarSizeSubtitle",
    "recentsAvatarSize",
    "recentsAvatarSizeSubtitle",
    "openDialpadOnLaunch",
    "openDialpadOnLaunchSubtitle",
]

EN_COPY = ("en_AU", "en_CA", "en_GB", "en_IN")


def main() -> int:
    template = json.loads((L10N / "app_en.arb").read_text(encoding="utf-8"))
    en = {k: template[k] for k in KEYS}
    bundle = json.loads(BUNDLE.read_text(encoding="utf-8"))
    overrides = json.loads(OVERRIDES.read_text(encoding="utf-8"))

    for tag, vals in overrides.items():
        bundle[tag] = vals

    for tag in EN_COPY:
        bundle[tag] = dict(en)

    BUNDLE.write_text(json.dumps(bundle, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")

    for tag, vals in bundle.items():
        jpath = TRANS / f"{tag}.json"
        if not jpath.exists():
            continue
        data = json.loads(jpath.read_text(encoding="utf-8"))
        for k in KEYS:
            if k in vals:
                data[k] = vals[k]
        jpath.write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")

    subprocess.run(
        [sys.executable, str(ROOT / "tool" / "generate_locale_arbs.py")],
        check=True,
        cwd=ROOT,
    )
    print("Offline overrides applied. Run: flutter gen-l10n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())