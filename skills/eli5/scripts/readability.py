#!/usr/bin/env python3
"""Quick readability check for an explanation draft.

Reports word count, average sentence length, Flesch-Kincaid grade and the
longest words, so you can see whether a draft fits a child or a grade level.
Standard library only.

Usage:
  python readability.py draft.txt
  python readability.py --grade 3 draft.txt      # compare to a target grade
  python readability.py --json draft.txt          # machine-readable output
  echo "Some text." | python readability.py -

The score is a rough guide for English text. Meaning matters more than numbers:
a short sentence with an unexplained word can still lose a child.
"""
from __future__ import annotations

import argparse
import json
import re
import sys

WORD_RE = re.compile(r"[A-Za-z]+(?:['\u2019][A-Za-z]+)*")
SENTENCE_END_RE = re.compile(r"[.!?]+[\"'\u201d\u2019)]*(?:\s+|$)|\n\s*\n")
MARKDOWN_RE = re.compile(r"```.*?```|`[^`]*`|^\s*[#>*\-|]+\s*", re.DOTALL | re.MULTILINE)


def count_syllables(word: str) -> int:
    word = word.lower().strip("'\u2019")
    if not word:
        return 0
    if len(word) <= 3:
        return 1
    word = re.sub(r"(?:[^laeiouy]es|ed|[^laeiouy]e)$", "", word)
    word = re.sub(r"^y", "", word)
    groups = re.findall(r"[aeiouy]{1,2}", word)
    return max(1, len(groups))


def split_sentences(text: str) -> list[str]:
    parts = [p.strip() for p in SENTENCE_END_RE.split(text)]
    return [p for p in parts if WORD_RE.search(p)]


def analyse(text: str) -> dict:
    clean = MARKDOWN_RE.sub(" ", text)
    sentences = split_sentences(clean)
    words = WORD_RE.findall(clean)
    if not words:
        return {"words": 0, "sentences": 0}
    syllables = [count_syllables(w) for w in words]
    n_words = len(words)
    n_sent = max(1, len(sentences))
    words_per_sentence = n_words / n_sent
    syllables_per_word = sum(syllables) / n_words
    grade = 0.39 * words_per_sentence + 11.8 * syllables_per_word - 15.59
    reading_ease = 206.835 - 1.015 * words_per_sentence - 84.6 * syllables_per_word
    long_words = sorted(
        {w.lower() for w, s in zip(words, syllables) if s >= 3},
        key=lambda w: (-count_syllables(w), w),
    )
    longest_sentence = max(sentences, key=lambda s: len(WORD_RE.findall(s)), default="")
    return {
        "words": n_words,
        "sentences": len(sentences),
        "avg_words_per_sentence": round(words_per_sentence, 1),
        "longest_sentence_words": len(WORD_RE.findall(longest_sentence)),
        "fk_grade": round(grade, 1),
        "reading_ease": round(reading_ease, 1),
        "long_word_share": round(sum(1 for s in syllables if s >= 3) / n_words, 3),
        "long_words": long_words[:15],
    }


def main() -> int:
    parser = argparse.ArgumentParser(description="Readability check for an explanation draft")
    parser.add_argument("file", help="text or markdown file, or - for stdin")
    parser.add_argument("--grade", type=float, help="target US school grade (e.g. 3 for an 8-year-old)")
    parser.add_argument("--json", action="store_true", help="print JSON")
    args = parser.parse_args()

    if args.file == "-":
        text = sys.stdin.read()
    else:
        with open(args.file, encoding="utf-8") as f:
            text = f.read()

    result = analyse(text)
    if args.grade is not None and result.get("words"):
        result["target_grade"] = args.grade
        result["fits_target"] = result["fk_grade"] <= args.grade + 1

    if args.json:
        print(json.dumps(result, indent=2))
        return 0

    if not result.get("words"):
        print("No words found.")
        return 0

    print(f"Words: {result['words']}  Sentences: {result['sentences']}")
    print(f"Average words per sentence: {result['avg_words_per_sentence']}"
          f"  (longest: {result['longest_sentence_words']})")
    print(f"Flesch-Kincaid grade: {result['fk_grade']}  Reading ease: {result['reading_ease']}")
    if result["long_words"]:
        print("Long words (3+ syllables): " + ", ".join(result["long_words"]))
    if "fits_target" in result:
        verdict = "fits" if result["fits_target"] else "too hard"
        print(f"Target grade {args.grade:g}: {verdict}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
