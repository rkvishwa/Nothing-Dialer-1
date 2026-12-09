#!/usr/bin/env python3
"""Translate the 6 newest UI strings into every locale (MyMemory, one request/locale).

If MyMemory/Google rate-limit you, use offline curated strings instead (no API):

  python tool/apply_offline_new_ui_keys.py
  flutter gen-l10n
"""
from __future__ import annotations

import json
import subprocess
import sys
import time
from pathlib import Path

from deep_translator import MyMemoryTranslator

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "tool"))
from translate_all_locales import EN_COPY, GT_TARGET, load_en_strings

L10N = ROOT / "lib" / "l10n"
TRANS = L10N / "translations"
SPLIT = "|||SPLIT|||"

KEYS = [
    "contactAvatarSize",
    "contactAvatarSizeSubtitle",
    "recentsAvatarSize",
    "recentsAvatarSizeSubtitle",
    "openDialpadOnLaunch",
    "openDialpadOnLaunchSubtitle",
]

# MyMemory uses BCP-47-like tags.
MM_TARGET: dict[str, str] = {
    "af": "af-ZA",
    "am": "am-ET",
    "ar": "ar-SA",
    "as": "as-IN",
    "az": "az-AZ",
    "be": "be-BY",
    "bg": "bg-BG",
    "bn": "bn-IN",
    "bs": "bs-BA",
    "ca": "ca-ES",
    "cs": "cs-CZ",
    "cy": "cy-GB",
    "da": "da-DK",
    "de": "de-DE",
    "el": "el-GR",
    "es": "es-ES",
    "es_419": "es-MX",
    "es_MX": "es-MX",
    "et": "et-EE",
    "eu": "eu-ES",
    "fa": "fa-IR",
    "fi": "fi-FI",
    "fil": "fil-PH",
    "fr": "fr-FR",
    "fr_CA": "fr-CA",
    "gl": "gl-ES",
    "gu": "gu-IN",
    "he": "he-IL",
    "hi": "hi-IN",
    "hr": "hr-HR",
    "hu": "hu-HU",
    "hy": "hy-AM",
    "id": "id-ID",
    "is": "is-IS",
    "it": "it-IT",
    "ja": "ja-JP",
    "ka": "ka-GE",
    "kk": "kk-KZ",
    "km": "km-KH",
    "kn": "kn-IN",
    "ko": "ko-KR",
    "ky": "ky-KG",
    "lo": "lo-LA",
    "lt": "lt-LT",
    "lv": "lv-LV",
    "mk": "mk-MK",
    "ml": "ml-IN",
    "mn": "mn-MN",
    "mr": "mr-IN",
    "ms": "ms-MY",
    "my": "my-MM",
    "nb": "nb-NO",
    "ne": "ne-NP",
    "nl": "nl-NL",
    "or": "or-IN",
    "pa": "pa-IN",
    "pl": "pl-PL",
    "pt": "pt-PT",
    "pt_BR": "pt-BR",
    "pt_PT": "pt-PT",
    "ro": "ro-RO",
    "ru": "ru-RU",
    "si": "si-LK",
    "sk": "sk-SK",
    "sl": "sl-SI",
    "sq": "sq-AL",
    "sr": "sr-Latn-RS",
    "sv": "sv-SE",
    "sw": "sw-KE",
    "ta": "ta-IN",
    "te": "te-IN",
    "th": "th-TH",
    "tl": "tl-PH",
    "tr": "tr-TR",
    "uk": "uk-UA",
    "ur": "ur-PK",
    "uz": "uz-UZ",
    "vi": "vi-VN",
    "zh": "zh-CN",
    "zh_CN": "zh-CN",
    "zh_HK": "zh-TW",
    "zh_TW": "zh-TW",
    "zu": "zu-ZA",
}


def translate_locale(values: list[str], tag: str) -> list[str]:
    target = MM_TARGET.get(tag)
    if not target:
        return values
    payload = f"\n{SPLIT}\n".join(values)
    for attempt in range(3):
        try:
            translator = MyMemoryTranslator(source="en-GB", target=target)
            out = translator.translate(payload)
            parts = [p.strip() for p in out.split(SPLIT)]
            if len(parts) == len(values):
                return parts
        except Exception as e:  # noqa: BLE001
            print(f"  retry {attempt + 1} ({e})", flush=True)
            time.sleep(2.0 * (attempt + 1))
    try:
        translator = MyMemoryTranslator(source="en-GB", target=target)
    except Exception as e:  # noqa: BLE001
        print(f"  unsupported target {target} ({e})", flush=True)
        return values
    out: list[str] = []
    for v in values:
        try:
            out.append(translator.translate(v))
            time.sleep(0.35)
        except Exception:  # noqa: BLE001
            out.append(v)
    if any(a != b for a, b in zip(out, values)):
        return out
    print(f"  keeping English for {tag}", flush=True)
    return values


def main() -> int:
    import argparse

    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--only-missing",
        action="store_true",
        help="Skip locales whose 6 keys are already non-English",
    )
    args = parser.parse_args()

    en = load_en_strings()
    values = [en[k] for k in KEYS]
    TRANS.mkdir(parents=True, exist_ok=True)
    tags = sorted(set(GT_TARGET) | EN_COPY)
    bundle: dict[str, dict[str, str]] = {}
    existing_bundle: dict[str, dict[str, str]] = {}
    bundle_path = TRANS / "new_ui_keys_by_locale.json"
    if bundle_path.exists():
        raw = json.loads(bundle_path.read_text(encoding="utf-8"))
        existing_bundle = {k: v for k, v in raw.items() if isinstance(v, dict)}

    for i, tag in enumerate(tags):
        out_path = TRANS / f"{tag}.json"
        existing: dict[str, str] = {}
        if out_path.exists():
            raw = json.loads(out_path.read_text(encoding="utf-8"))
            existing = {k: v for k, v in raw.items() if isinstance(v, str)}

        if args.only_missing and tag not in EN_COPY:
            if not all(existing.get(k) == en.get(k) for k in KEYS):
                bundle[tag] = {k: existing.get(k, en[k]) for k in KEYS}
                continue

        if tag in EN_COPY:
            translated = values
        else:
            print(f"[{i + 1}/{len(tags)}] {tag}…", flush=True)
            translated = translate_locale(values, tag)
            time.sleep(0.8)

        updates = {k: t for k, t in zip(KEYS, translated)}
        bundle[tag] = updates
        existing.update(updates)
        out_path.write_text(
            json.dumps(existing, ensure_ascii=False, indent=2) + "\n",
            encoding="utf-8",
        )

    merged_bundle = {**existing_bundle, **bundle}
    offline_path = TRANS / "new_ui_keys_offline_overrides.json"
    if offline_path.exists():
        offline = json.loads(offline_path.read_text(encoding="utf-8"))
        for tag, vals in offline.items():
            if not isinstance(vals, dict):
                continue
            cur = merged_bundle.setdefault(tag, {})
            for k in KEYS:
                if k in vals and (tag in EN_COPY or cur.get(k) == en.get(k)):
                    cur[k] = vals[k]

    bundle_path.write_text(
        json.dumps(merged_bundle, ensure_ascii=False, indent=2) + "\n",
        encoding="utf-8",
    )

    print("Regenerating ARBs…", flush=True)
    subprocess.run(
        [sys.executable, str(ROOT / "tool" / "generate_locale_arbs.py")],
        check=True,
        cwd=ROOT,
    )
    print("Done. Run: flutter gen-l10n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())