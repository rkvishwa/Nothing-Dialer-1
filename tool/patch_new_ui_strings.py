#!/usr/bin/env python3
"""Insert the latest UI strings into every app_*.arb (English fallback + a few locales)."""
from __future__ import annotations

import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
L10N = ROOT / "lib" / "l10n"
TRANS = L10N / "translations"

KEYS = [
    "contactAvatarSize",
    "contactAvatarSizeSubtitle",
    "recentsAvatarSize",
    "recentsAvatarSizeSubtitle",
    "openDialpadOnLaunch",
    "openDialpadOnLaunchSubtitle",
]


def main() -> None:
    en = json.loads((L10N / "app_en.arb").read_text(encoding="utf-8"))
    TRANS.mkdir(parents=True, exist_ok=True)
    patched_arb = 0
    for arb_path in sorted(L10N.glob("app_*.arb")):
        tag = arb_path.stem.replace("app_", "")
        if tag == "en":
            continue
        data = json.loads(arb_path.read_text(encoding="utf-8"))
        changed = False
        for k in KEYS:
            if k in data:
                continue
            data[k] = en[k]
            changed = True
        if changed:
            arb_path.write_text(
                json.dumps(data, ensure_ascii=False, indent=2) + "\n",
                encoding="utf-8",
            )
            patched_arb += 1
        jpath = TRANS / f"{tag}.json"
        existing: dict[str, str] = {}
        if jpath.exists():
            raw = json.loads(jpath.read_text(encoding="utf-8"))
            existing = {k: v for k, v in raw.items() if isinstance(v, str)}
        jchanged = False
        for k in KEYS:
            if k in existing:
                continue
            existing[k] = en[k]
            jchanged = True
        if jchanged:
            jpath.write_text(
                json.dumps(existing, ensure_ascii=False, indent=2) + "\n",
                encoding="utf-8",
            )
    print(f"Patched {patched_arb} locale ARB files with English fallback for {len(KEYS)} keys.")


if __name__ == "__main__":
    main()