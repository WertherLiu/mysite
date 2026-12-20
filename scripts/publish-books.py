"""Build Quarto books changed since the last successful publication on main."""
from concurrent.futures import ThreadPoolExecutor
from html.parser import HTMLParser
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
from urllib.parse import unquote, urlsplit
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED

ROOT = Path(__file__).resolve().parents[1]
BOOKS = ROOT / "books"
STATE = ROOT / ".github/book-builds.json"
MONEY_ASSETS = "https://assets.yalinliu.org/Books/Money/assets/"
MAPS = {"industrial-organization": "source-map.json", "financial-accounting": "migration.json"}


def git(*args):
    return subprocess.check_output(["git", *args], cwd=ROOT, text=True, encoding="utf-8").strip()


class Page(HTMLParser):
    def __init__(self, file):
        super().__init__()
        self.links = set()
        self.math = False
        self.feed(file.read_text(encoding="utf-8"))

    def handle_starttag(self, tag, attrs):
        attrs = dict(attrs)
        self.math |= "math" in attrs.get("class", "").split()
        for key in ("src", "href", "poster"):
            if attrs.get(key):
                self.links.add(attrs[key])


def validate(book):
    out = book / "docs"
    home = Page(out / "index.html")
    for name in ("search.json", "styles.css"):
        if not (out / name).is_file():
            raise ValueError(f"Missing {book.name}/{name}")
    if book.name in MAPS:
        items = json.loads((book / MAPS[book.name]).read_text(encoding="utf-8"))
        if len({i["id"] for i in items}) != len(items) or not items:
            raise ValueError(f"Invalid chapter map for {book.name}")
        if "https://yalinliu.org/study/" not in home.links:
            raise ValueError(f"Missing study link in {book.name}")
        for item in items:
            if not (book / item["chapter"]).is_file():
                raise ValueError(f"Missing source: {item['chapter']}")
    linked = {unquote(urlsplit(link).path).removeprefix("./") for link in home.links}
    sources = [*book.glob("*.qmd"), *book.glob("chapters/*.qmd")]
    for source in sources:
        name = source.relative_to(book).with_suffix(".html").as_posix()
        file = out / name
        page = Page(file)
        if name != "index.html" and name not in linked:
            raise ValueError(f"Chapter missing from navigation: {file}")
        if book.name == "industrial-organization" and name != "index.html" and not page.math:
            raise ValueError(f"Missing rendered equations: {file}")
        for link in page.links:
            url = urlsplit(link)
            if url.scheme or url.netloc or not url.path or url.path.startswith("/"):
                continue
            path = (file.parent / unquote(url.path)).resolve()
            if not path.is_relative_to(out) or not path.exists():
                raise ValueError(f"Broken resource in {file}: {link}")
    for svg in (book / "assets").glob("*.svg"):
        if not (out / "assets" / svg.name).is_file():
            raise ValueError(f"Missing figure {svg}")
    print(f"Validated {book.name}: {len(sources)} pages", flush=True)


def render(book):
    subprocess.run(["quarto", "render", "--to", "html", "--no-execute"],
                   cwd=book, check=True)
    validate(book)


def publish(book):
    out = book / "docs"
    if book.name == "monetary-economics":
        # Keep relative paths in manuscripts and local previews. The website uses R2.
        for page in out.rglob("*.html"):
            html = page.read_text(encoding="utf-8")
            html = re.sub(r"""(\b(?:src|href)=["'])(?:\./|\.\./)*assets/""",
                          lambda m: m[1] + MONEY_ASSETS, html)
            page.write_text(html, encoding="utf-8")
    dest = ROOT / "static/books" / book.name
    if dest.is_dir():
        shutil.rmtree(dest)
    shutil.copytree(out, dest)
    if book.name == "quarto-book-template":
        archive = ROOT / "static/templates/quarto-book-template.zip"
        archive.parent.mkdir(parents=True, exist_ok=True)
        with ZipFile(archive, "w") as bundle:
            for name in git("ls-files", "-z", "--", "books/quarto-book-template/").strip("\0").split("\0"):
                entry = ZipInfo(Path(name).relative_to("books").as_posix())
                bundle.writestr(entry, (ROOT / name).read_bytes(), compress_type=ZIP_DEFLATED)


def main():
    books = sorted(p.parent for p in BOOKS.glob("*/_quarto.yml"))
    if not books:
        raise ValueError("No Quarto books found")
    if sys.argv[1:] == ["--verify"]:
        for book in books:
            validate(book)
        return
    if os.environ.get("GITHUB_ACTIONS") != "true":
        raise SystemExit("Use --verify for a local check of rendered docs.")
    # Compare complete trees, even if a newer run replaced a queued Actions run.
    previous = json.loads(STATE.read_text()) if STATE.exists() else {}
    revision = git("rev-parse", "HEAD:scripts/publish-books.py", "HEAD:.github/workflows/publish-books.yml")
    current = {"publisher": revision.splitlines()}
    rebuild = previous.get("publisher") != current["publisher"] or os.environ.get("GITHUB_EVENT_NAME") == "workflow_dispatch"
    changed = []
    for book in books:
        current[book.name] = git("rev-parse", f"HEAD:books/{book.name}")
        if rebuild or previous.get(book.name) != current[book.name]:
            changed.append(book)
    with ThreadPoolExecutor(max_workers=2) as pool:
        list(pool.map(render, changed))
    for book in changed:
        publish(book)
    STATE.write_text(json.dumps(current, indent=2, sort_keys=True) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
