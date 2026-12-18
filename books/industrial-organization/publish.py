"""Publish the Quarto output only after checking all chapters, math and figures."""
from pathlib import Path
from html.parser import HTMLParser
from urllib.parse import urlsplit, unquote
import json
import shutil

ROOT = Path('books/industrial-organization')
OUTPUT = ROOT / 'docs'
DEST = Path('static/books/industrial-organization')
ARCHIVE = Path('content/cn/study/archive/industrial-organization')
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
        note = ARCHIVE / (item['id'] + '.md')
        assert BOOK_LINK + page.relative_to(OUTPUT).as_posix() in note.read_text(encoding='utf-8'), note
    for source in (ROOT / 'chapters').glob('*.qmd'):
        assert (OUTPUT / 'chapters' / source.with_suffix('.html').name).is_file(), source
    for svg in (ROOT / 'assets').glob('*.svg'):
        assert (OUTPUT / 'assets' / svg.name).is_file(), f'Missing figure {svg}'
    if DEST.exists():
        shutil.rmtree(DEST)
    shutil.copytree(OUTPUT, DEST)
    print(f'Validated and published {len(items)} chapters and {len(list((ROOT / "assets").glob("*.svg")))} SVG figures.')

if __name__ == '__main__':
    main()
