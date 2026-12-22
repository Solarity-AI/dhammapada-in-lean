#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
# SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
"""Rebuild data/text/*.tsv and data/passages/suttas.tsv from the published sources and compare with the pinned files.

  python3 data/fetch.py           # compare (needs the network)
  python3 data/fetch.py --write   # write the files, then run tools/pin.py --write
"""
import json
import re
import sys
import urllib.request
from concurrent.futures import ThreadPoolExecutor
from functools import lru_cache
from pathlib import Path

DATA = Path(__file__).resolve().parent
BILARA = "https://raw.githubusercontent.com/suttacentral/bilara-data/8105c9fa86e604e7aa7399fc3b2453faceac9686"
MULLER = "https://www.gutenberg.org/cache/epub/2017/pg2017.txt"
# The last verse of each of the 26 chapters.
ENDS = [20, 32, 43, 59, 75, 89, 99, 115, 128, 145, 156, 166, 178, 196, 208, 220, 234, 255, 272, 289, 305, 319, 333, 359, 382, 423]
STARTS = [1] + [e + 1 for e in ENDS[:-1]]


@lru_cache(None)
def get(url: str) -> str:
    with urllib.request.urlopen(urllib.request.Request(url, headers={"User-Agent": "text-check/1.0"}), timeout=60) as r:
        return r.read().decode("utf-8-sig")


def tsv(verses: dict) -> str:
    """1 line per verse that has words, under its chapter and its number in the whole book."""
    return "".join(f"dhp {c}:{n}\t{verses[n]}\n" for c, (a, z) in enumerate(zip(STARTS, ENDS), 1) for n in range(a, z + 1) if verses.get(n))


@lru_cache(None)
def pages() -> list:
    """The 26 chapters in Pali: for each, its lines by number."""
    urls = [f"{BILARA}/root/pli/ms/sutta/kn/dhp/dhp{a}-{z}_root-pli-ms.json" for a, z in zip(STARTS, ENDS)]
    with ThreadPoolExecutor(8) as pool:
        return [json.loads(page) for page in pool.map(get, urls)]


def pali() -> str:
    """The lines of a verse, joined by a space. Lines numbered 0 are headings and are left out, and so are the
    closing words of a chapter, from its line "Yamakavaggo paṭhamo." (the 1st chapter, on pairs) to its end."""
    verses: dict = {}
    for page in pages():
        lines = [(k, " ".join(t.split())) for k, t in page.items() if re.fullmatch(r"dhp\d+:[1-9]\d*", k)]
        end = [i for i, (_, t) in enumerate(lines) if re.fullmatch(r"\S+vaggo \S+\.", t)]
        assert len(end) == 1, "a chapter has 1 closing line"
        for key, text in lines[:end[0]]:
            verses.setdefault(int(key[3:].split(":")[0]), []).append(text)
    return tsv({n: " ".join(lines) for n, lines in verses.items()})


def muller() -> str:
    """The numbered paragraphs. A paragraph with 2 numbers ("58, 59.") stands under the first."""
    body = get(MULLER).replace("\r", "").split("Chapter I. The Twin-Verses", 1)[1].split("*** END", 1)[0]
    verses = {}
    for paragraph in re.split(r"\n\s*\n", body):
        m = re.fullmatch(r"(\d+)(?:, \d+)?\. (.*)", " ".join(paragraph.split()))
        if m:
            verses[int(m[1])] = m[2]
    return tsv(verses)


def suttas() -> str:
    """In Pali: the sentence of the 7 sets (DN 16), the 22 steps of the chain (SN 12.1), and the closing
    verses of the Dhammapada that count its verses."""
    dn = json.loads(get(f"{BILARA}/root/pli/ms/sutta/dn/dn16_root-pli-ms.json"))
    sn = json.loads(get(f"{BILARA}/root/pli/ms/sutta/sn/sn12/sn12.1_root-pli-ms.json"))
    lines = [("dn16:3.50.5", dn)] + [(f"sn12.1:2.{i}", sn) for i in range(2, 13)] + [(f"sn12.1:3.{i}", sn) for i in range(1, 12)]
    lines += [(f"dhp423:{i}", pages()[-1]) for i in range(27, 55)]
    return "".join(f"{key}\t{' '.join(page[key].split())}\n" for key, page in lines)


def main() -> int:
    bad = 0
    for path, make in ((DATA / "text/pali.tsv", pali),
                       (DATA / "text/muller.tsv", muller), (DATA / "passages/suttas.tsv", suttas)):
        text = make()
        if "--write" in sys.argv:
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(text, encoding="utf-8")
        same = path.exists() and path.read_text(encoding="utf-8") == text
        bad += not same
        print("✅" if same else "❌", f"{path.name}: {text.count(chr(10))} lines", "match the source" if same else "differ")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
