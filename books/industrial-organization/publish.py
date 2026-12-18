"""Publish the Quarto output only after checking all chapters, math and figures."""
from pathlib import Path
from html.parser import HTMLParser
from urllib.parse import urlsplit, unquote
import json
import re
import shutil
import hashlib

ROOT = Path('books/industrial-organization')
OUTPUT = ROOT / 'docs'
DEST = Path('static/books/industrial-organization')
STUDY = Path('content/cn/study')
BOOK_LINK = '/books/industrial-organization/'

class Page(HTMLParser):
    def __init__(self, path):
        super().__init__()
        self.links = []
        self.images = []
        self.math = 0
        self.feed(path.read_text(encoding='utf-8'))
    def handle_starttag(self, tag, attrs):
        a = dict(attrs)
        if tag == 'a' and a.get('href'):
            self.links.append(a['href'])
        if tag == 'img' and a.get('src'):
            self.images.append(a['src'])
        if 'math' in a.get('class', '').split():
            self.math += 1

def update_index(text, items):
    start, tail = text.split('### 微观经济学\n', 1)
    micro, end = tail.split('\n### 宏观经济学', 1)
    ids = {x['id'] for x in items}
    kept = [line for line in micro.splitlines() if not any(f'"{i}.md"' in line for i in ids)]
    if BOOK_LINK not in micro:
        kept.insert(1, '1. 2026-12-18 [产业组织理论（Industrial Organization）](' + BOOK_LINK + ')')
    n = 0
    for i, line in enumerate(kept):
        if re.match(r'^\d+\. ', line):
            n += 1
            kept[i] = re.sub(r'^\d+\. ', f'{n}. ', line)
    return start + '### 微观经济学\n' + '\n'.join(kept).rstrip() + '\n\n### 宏观经济学' + end

def main():
    items = json.loads((ROOT / 'source-map.json').read_text(encoding='utf-8'))
    assert len(items) == 16 and len({x['id'] for x in items}) == 16, 'Missing source chapter'
    assert (OUTPUT / 'index.html').is_file(), 'Missing book homepage'
    assert (OUTPUT / 'search.json').is_file(), 'Missing search index'
    assert (OUTPUT / 'styles.css').is_file(), 'Missing template stylesheet'
    homepage = Page(OUTPUT / 'index.html')
    assert 'https://yalinliu.org/study/' in homepage.links, 'Missing return link to study page'
    linked = {str((OUTPUT / unquote(urlsplit(x).path)).resolve()) for x in homepage.links if not urlsplit(x).scheme and not x.startswith('/')}
    for item in items:
        page = OUTPUT / Path(item['chapter']).with_suffix('.html')
        assert page.is_file(), f'Missing chapter {page}'
        assert str(page.resolve()) in linked, f'Missing chapter link {page}'
        p = Page(page)
        assert p.math > 0, f'Math not rendered in {page}'
        for link in p.links + p.images:
            path = unquote(urlsplit(link).path)
            if not urlsplit(link).scheme and (path.endswith('.svg') or (path.endswith('.html') and not path.startswith('/'))):
                assert (page.parent / path).is_file(), f'Broken chapter resource in {page}: {link}'
    for svg in (ROOT / 'assets').glob('*.svg'):
        assert (OUTPUT / 'assets' / svg.name).is_file(), f'Missing figure {svg}'
    index = STUDY / '_index.md'
    old = index.read_text(encoding='utf-8')
    # Before the initial publication, check that articles did not change after compilation.
    if BOOK_LINK not in old:
        for item in items:
            data = (STUDY / (item['id'] + '.md')).read_bytes()
            sha = hashlib.sha1(b'blob ' + str(len(data)).encode() + b'\0' + data).hexdigest()
            assert sha == item['original_sha'], f'Original article changed: {item["id"]}'
    new = update_index(old, items)
    assert BOOK_LINK in new
    # Preserve all original posts at their URLs; only the study index is consolidated.
    if DEST.exists():
        shutil.rmtree(DEST)
    shutil.copytree(OUTPUT, DEST)
    index.write_text(new, encoding='utf-8')
    print(f'Validated and published {len(items)} chapters and {len(list((ROOT / "assets").glob("*.svg")))} SVG figures.')

if __name__ == '__main__':
    main()
