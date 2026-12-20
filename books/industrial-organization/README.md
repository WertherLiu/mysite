# 产业组织理论（Industrial Organization）

由个人网站微观经济学栏目现有 16 篇笔记编排而成，使用上传的 `quarto-book-template.zip` 中的 Cosmo 主题及原样 `styles.css`，章节顺序参照 IO Notes（2026-11-16）。

- `quarto preview`：本地预览。
- `quarto render --to html`：输出到 `docs/`。
- `source-map.json`：原文章、章节及讲义节号的对应关系。
- GitHub Actions 在渲染和校验通过后将 `docs/` 同步到 `static/books/industrial-organization/`。书稿只维护一份，Hugo 按章节映射将原笔记网址跳转到对应章节。

章内数学式采用 Quarto/Pandoc 的 `$...$` 与 `$$...$$` 定界符，MathJax 渲染；原 Hugo shortcode 交叉引用已转换为书内章节链接。插图存入 `assets/`。
