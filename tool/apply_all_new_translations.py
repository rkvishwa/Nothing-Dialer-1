#!/usr/bin/env python3
"""Merge translated batches into translations/*.json and app_*.arb, and strip em dashes."""
from __future__ import annotations

import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
L10N = ROOT / "lib" / "l10n"
TRANS = L10N / "translations"

EN_COPY = ("en_AU", "en_CA", "en_GB", "en_IN")


def strip_em_dashes(obj):
    if isinstance(obj, str):
        return obj.replace("\u2014", "-")
    if isinstance(obj, list):
        return [strip_em_dashes(x) for x in obj]
    if isinstance(obj, dict):
        return {k: strip_em_dashes(v) for k, v in obj.items()}
    return obj


def main() -> int:
    en_arb = json.loads((L10N / "app_en.arb").read_text(encoding="utf-8"))
    en_strings = {
        k: v
        for k, v in en_arb.items()
        if isinstance(v, str) and not k.startswith("@")
    }

    merged: dict[str, dict[str, str]] = {}
    for batch_path in sorted(TRANS.glob("batch_*.json")):
        raw = json.loads(batch_path.read_text(encoding="utf-8"))
        for tag, vals in raw.items():
            if isinstance(vals, dict):
                merged.setdefault(tag, {}).update(vals)

    # Ensure English regional variants have all keys from app_en.arb.
    for tag in EN_COPY:
        merged[tag] = dict(en_strings)

    # Save combined bundle.
    bundle_path = TRANS / "all_new_ui_keys_by_locale.json"
    bundle_path.write_text(
        json.dumps(strip_em_dashes(merged), ensure_ascii=False, indent=2) + "\n",
        encoding="utf-8",
    )

    # Patch per-locale translation JSONs and ARBs.
    for tag, vals in sorted(merged.items()):
        jpath = TRANS / f"{tag}.json"
        if jpath.exists():
            jdata = json.loads(jpath.read_text(encoding="utf-8"))
            jdata.update(vals)
            jdata = strip_em_dashes(jdata)
            jpath.write_text(
                json.dumps(jdata, ensure_ascii=False, indent=2) + "\n",
                encoding="utf-8",
            )

        arb_path = L10N / f"app_{tag}.arb"
        if arb_path.exists():
            adata = json.loads(arb_path.read_text(encoding="utf-8"))
            for k, v in vals.items():
                adata[k] = v
            # Ensure @metadata for placeholders exists if in en_arb.
            for k, v in en_arb.items():
                if k.startswith("@") and k != "@@locale" and k not in adata:
                    adata[k] = v
            adata = strip_em_dashes(adata)
            arb_path.write_text(
                json.dumps(adata, ensure_ascii=False, indent=2) + "\n",
                encoding="utf-8",
            )
            print(f"Updated {arb_path.name}")

    # Strip any remaining em dashes in any ARB or translation JSON.
    for p in sorted(L10N.glob("app_*.arb")):
        text = p.read_text(encoding="utf-8")
        if "\u2014" in text:
            p.write_text(text.replace("\u2014", "-"), encoding="utf-8")
            print(f"Stripped em dash in {p.name}")

    for p in sorted(TRANS.glob("*.json")):
        text = p.read_text(encoding="utf-8")
        if "\u2014" in text:
            p.write_text(text.replace("\u2014", "-"), encoding="utf-8")
            print(f"Stripped em dash in {p.name}")

    # Remove temporary batch files.
    for batch_path in sorted(TRANS.glob("batch_*.json")):
        batch_path.unlink()

    print("Done applying translations.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
