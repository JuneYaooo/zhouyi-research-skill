#!/usr/bin/env python3
"""Search packaged Zhouyi keyframe evidence."""

from __future__ import annotations

import argparse
import json
from pathlib import Path


def main() -> None:
    parser = argparse.ArgumentParser(description="Search Zhouyi image evidence.")
    parser.add_argument("terms", nargs="+", help="Keywords to search for.")
    parser.add_argument("--limit", type=int, default=20, help="Maximum results to print.")
    args = parser.parse_args()

    root = Path(__file__).resolve().parents[1]
    index_path = root / "references/image_evidence_index.json"
    data = json.loads(index_path.read_text(encoding="utf-8"))
    terms = [term.lower() for term in args.terms]
    results = []

    for lesson in data["lessons"]:
        lesson_text = f"{lesson.get('lesson', '')} {lesson.get('title', '')}".lower()
        for item in lesson["selected"]:
            haystack = " ".join(
                [
                    lesson_text,
                    item.get("timestamp", ""),
                    item.get("reason", ""),
                    item.get("image_path", ""),
                    " ".join(item.get("keywords", [])),
                ]
            ).lower()
            score = sum(1 for term in terms if term in haystack)
            if score:
                results.append((score, lesson, item))

    results.sort(key=lambda row: (-row[0], row[1].get("lesson", ""), row[2].get("timestamp", "")))

    for _, lesson, item in results[: args.limit]:
        keywords = "、".join(item.get("keywords", []))
        print(f"{lesson['lesson']} {lesson['title']} | {item['timestamp']} | {keywords}")
        print(f"  image: {item['image_path']}")
        print(f"  manifest: {item['manifest_path']}")
        print(f"  reason: {item['reason']}")

    if len(results) > args.limit:
        print(f"... {len(results) - args.limit} more matches")


if __name__ == "__main__":
    main()
