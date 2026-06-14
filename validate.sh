#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export ROOT

python3 - <<'PY'
import json
import os
from pathlib import Path

root = Path(os.environ["ROOT"])
audit = json.loads((root / "references/hexagram_query_traceability_audit.json").read_text())
rows = audit["rows"]
assert len(rows) == 64, len(rows)
assert sum(1 for row in rows if row["query_readiness"] == "complete-textual-route") == 64
assert sum(row["kong_yingda"]["section_count"] for row in rows) == 580
assert sum(row["li_dingzuo"]["section_count"] for row in rows) == 580

images = json.loads((root / "references/image_evidence_index.json").read_text())
items = [item for lesson in images["lessons"] for item in lesson["selected"]]
missing = [item["image_path"] for item in items if not (root / item["image_path"]).exists()]
assert len(items) == 166, len(items)
assert not missing, missing[:10]

media_ext = {".mp3", ".mp4", ".m4a", ".wav", ".mov", ".avi", ".mkv", ".webm"}
media = [p for p in root.rglob("*") if p.suffix.lower() in media_ext]
failed = [
    p for p in root.rglob("*")
    if (p.name.startswith("file_") and p.suffix == ".bin")
    or (p.name.startswith("headers_") and p.suffix == ".txt")
]
pycache = [p for p in root.rglob("__pycache__")]
empty_dirs = [p for p in root.rglob("*") if p.is_dir() and not any(p.iterdir()) and ".git" not in p.parts]
removed_runtime_dirs = [
    root / "references/source_courses/lin-yizheng-yijing-jiedu/keyframe_candidates",
    root / "references/source_courses/lin-yizheng-yijing-jiedu/visual_frames",
    root / "references/source_courses/lin-yizheng-yijing-jiedu/visual_frames_filtered",
    root / "references/source_courses/lin-yizheng-yijing-jiedu/keyframe_selection/sheets",
    root / "references/source_courses/lin-yizheng-yijing-jiedu/documents/official_materials",
]
assert not media, media[:5]
assert not failed, failed[:5]
assert not pycache, pycache[:5]
assert not empty_dirs, empty_dirs[:5]
assert not [p for p in removed_runtime_dirs if p.exists()]

quote = chr(34)
forbidden_text = [
    "/Users/june/code/github/" + "lineage-skill",
    "course-001" + "/",
    "course-002" + "/",
    quote + "audio" + "_path" + quote,
    quote + "source" + "_dir" + quote,
    quote + "package" + "_path" + quote,
    quote + "source" + "_package" + quote,
    "candidate" + "_path",
    "keyframes_model" + "_selected",
]
text_files = [
    p for p in root.rglob("*")
    if p.is_file() and ".git" not in p.parts and p.suffix.lower() in {".md", ".json", ".yaml", ".yml", ".sh", ".py"}
]
stale = []
for path in text_files:
    text = path.read_text(encoding="utf-8")
    for needle in forbidden_text:
        if needle in text:
            stale.append((path.relative_to(root), needle))
            break
assert not stale, stale[:10]

for rel in ["references/course_package.json", "references/evidence_map.json"]:
    data = json.loads((root / rel).read_text())
    missing_paths = set()

    def collect_paths(value):
        if isinstance(value, dict):
            for key, item in value.items():
                if key in {"path", "source"} and isinstance(item, str) and not item.startswith(("http://", "https://")):
                    root_relative = root / item
                    references_relative = root / "references" / item
                    if not root_relative.exists() and not references_relative.exists():
                        missing_paths.add(item)
                collect_paths(item)
        elif isinstance(value, list):
            for item in value:
                collect_paths(item)

    collect_paths(data)
    assert not missing_paths, (rel, sorted(missing_paths)[:10])

print("local audit ok")
PY

python3 /Users/june/.codex/skills/.system/skill-creator/scripts/quick_validate.py "$ROOT"
