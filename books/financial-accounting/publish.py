"""Check generated chapters and archived links before replacing the published book."""
from pathlib import Path
import json
import shutil

root = Path("books/financial-accounting")
out = root / "docs"
dest = Path("static/books/financial-accounting")
archive = Path("content/cn/study/archive/financial-accounting")
items = json.loads((root / "migration.json").read_text(encoding="utf-8"))
assert (out / "index.html").is_file(), "Missing book homepage"
assert (out / "search.json").is_file(), "Missing search index"
assert 'href="https://yalinliu.org/study/"' in (out / "index.html").read_text(encoding="utf-8")
for item in items:
    chapter = Path(item["chapter"]).with_suffix(".html")
    assert (out / chapter).is_file(), chapter
    note = archive / (item["id"] + ".md")
    assert "/books/financial-accounting/" + chapter.as_posix() in note.read_text(encoding="utf-8"), note
for source in (root / "chapters").glob("*.qmd"):
    assert (out / "chapters" / source.with_suffix(".html").name).is_file(), source

if dest.exists():
    shutil.rmtree(dest)
shutil.copytree(out, dest)
