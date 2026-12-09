#!/usr/bin/env python3
"""Apply offline translations for the 6 newest UI strings, then regen ARBs."""
from __future__ import annotations

import json
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
L10N = ROOT / "lib" / "l10n"
TRANS = L10N / "translations"
BUNDLE = L10N / "translations" / "new_ui_keys_by_locale.json"
TEMPLATE = L10N / "app_en.arb"

KEYS = [
    "contactAvatarSize",
    "contactAvatarSizeSubtitle",
    "recentsAvatarSize",
    "recentsAvatarSizeSubtitle",
    "openDialpadOnLaunch",
    "openDialpadOnLaunchSubtitle",
]

# English variants use the template strings.
EN_COPY = {"en_AU", "en_CA", "en_GB", "en_IN"}


def main() -> int:
    en = json.loads(TEMPLATE.read_text(encoding="utf-8"))
    en_vals = {k: en[k] for k in KEYS}
    bundle = json.loads(BUNDLE.read_text(encoding="utf-8"))

    for tag, overrides in bundle.items():
        if tag == "en":
            continue
        jpath = TRANS / f"{tag}.json"
        data: dict[str, str] = {}
        if jpath.exists():
            raw = json.loads(jpath.read_text(encoding="utf-8"))
            data = {k: v for k, v in raw.items() if isinstance(v, str)}
        for k in KEYS:
            if k in overrides:
                data[k] = overrides[k]
            elif tag in EN_COPY:
                data[k] = en_vals[k]
        jpath.write_text(
            json.dumps(data, ensure_ascii=False, indent=2) + "\n",
            encoding="utf-8",
        )

    subprocess.run(
        [sys.executable, str(ROOT / "tool" / "generate_locale_arbs.py")],
        check=True,
        cwd=ROOT,
    )
    subprocess.run(["flutter", "gen-l10n"], check=True, cwd=ROOT)
    print("Applied new UI translations and regenerated l10n.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())