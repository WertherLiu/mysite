"""Publish a successfully rendered accounting book and replace old articles with links."""
from pathlib import Path
import json
import re
import shutil

root = Path("books/financial-accounting")
out = root / "docs"
dest = Path("static/books/financial-accounting")
study = Path("content/cn/study")
items = json.loads((root / "migration.json").read_text(encoding="utf-8"))
assert (out / "index.html").is_file(), "Missing book homepage"
for item in items:
    assert (out / Path(item["chapter"]).with_suffix(".html")).is_file(), item["chapter"]

# Make all checks before modifying published content.
import hashlib
for item in items:
    p = study / (item["id"] + ".md")
    data = p.read_bytes()
    sha = hashlib.sha1(b"blob " + str(len(data)).encode() + b"\0" + data).hexdigest()
    assert sha == item["original_sha"] or b"financial-accounting/chapters/" in data, f"Source changed: {p}"

index = study / "_index.md"
body = index.read_text(encoding="utf-8")
a, rest = body.split("## 经济学\n", 1)
econ, tail = rest.split("\n### 微观经济学", 1)
ids = {item["id"] for item in items}
lines = [line for line in econ.splitlines() if not any(f'"{id}.md"' in line for id in ids)]
if "/books/financial-accounting/" not in econ:
    lines.insert(2, "1. 2026-12-15 [财务会计（Financial Accounting）](/books/financial-accounting/)")
n = 0
for i, line in enumerate(lines):
    if re.match(r"^\d+\. ", line):
        n += 1
        lines[i] = re.sub(r"^\d+\. ", f"{n}. ", line)
updated = a + "## 经济学\n" + "\n".join(lines).rstrip() + "\n\n### 微观经济学" + tail

if dest.exists():
    shutil.rmtree(dest)
shutil.copytree(out, dest)
for item in items:
    p = study / (item["id"] + ".md")
    data = p.read_text(encoding="utf-8")
    front = re.match(r"^---\n[\s\S]*?\n---\n", data).group()
    link = "/books/financial-accounting/" + str(Path(item["chapter"]).with_suffix(".html"))
    p.write_text(front + "\n本文已迁移至《财务会计》一书。\n\n[阅读本章节](" + link + ")\n", encoding="utf-8")
index.write_text(updated, encoding="utf-8")
