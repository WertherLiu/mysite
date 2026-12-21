# 写作与发布

## 写作入口

| 要修改的内容 | 打开这里 |
| --- | --- |
| 中文首页、关于 | [首页](content/cn/_index.md) · [关于](content/cn/about/_index.md) |
| 博客、文章 | [博客](content/cn/posts/) · [文章](content/cn/article/) |
| 学习笔记 | [数学](content/cn/study/mathematics/) · [宏观](content/cn/study/economics/macroeconomics/) · [微观](content/cn/study/economics/microeconomics/) · [计量](content/cn/study/economics/econometrics/) · [金融](content/cn/study/finance/) |
| 英文站 | [英文源稿](content/en/) |
| 财务会计、产业组织理论 | [会计章节](books/financial-accounting/chapters/) · [产业组织章节](books/industrial-organization/chapters/) |
| 亲密关系、货币经济学 | [亲密关系](books/intimate-relationships/) · [货币经济学](books/monetary-economics/) |
| 从卡夫卡到昆德拉、书籍模板 | [文学章节](books/western-literature/chapters/) · [Quarto 模板](books/quarto-book-template/) |
| 本地素材 | [图片](static/images/) · [视频](static/videos/) |

日常只需写正文。可以直接告诉 Codex “预览这篇文章”“同步 GitHub 最新内容”或“发布我刚改的金融笔记并检查上线结果”。指定内容后由 Codex 整理日期、标题、网址、目录、素材和发布范围，保留作者原稿及草稿状态。

### 单篇笔记和书籍

独立笔记按学科存放。发布时由 Codex 同步维护[中文学习目录](content/cn/study/_index.md)或[英文学习目录](content/en/study/_index.md)中的 Markdown 列表，检查遗漏、重复和失效链接。每个学科默认先列书籍，再按日期倒序列出笔记。中文笔记的公开地址为 `/study/slug/`，未指定 slug 时用文件名。不同学科也要避免重名。草稿可以在本地预览，发布前不加入目录。

《货币经济学》中文版列在中文目录，Money and Banking 列在英文目录。两版保留原有书籍网址，可在学习页切换语言。

已经收入《财务会计》和《产业组织理论》的内容请直接修改相应书籍 chapters 下的 .qmd 文件。学习目录只保留独立笔记。Hugo 根据两本书的章节映射自动生成旧网址跳转页。书籍网页位于 static/books，由程序生成。网站的 public 和 .site-work 都不用编辑。

### 图片和视频

小文件按文章放在 static/images/文章标识/ 和 static/videos/文章标识/。大文件上传 Cloudflare R2 后使用可公开访问的 HTTPS 地址。无需在仓库中再存一份。以下是引用格式示例。

~~~markdown
![图片说明](/images/example/figure.svg)
![图片说明](https://assets.yalinliu.org/example/photo.jpg)

{{< video src="/videos/example/clip.mp4" >}}
{{< video src="https://assets.yalinliu.org/example/movie.mp4" poster="/images/example/cover.jpg" >}}
~~~

这些视频写法适用于 Hugo 文章。Quarto 书稿使用书内 assets 相对路径或 R2 公开地址。不要把访问密钥、临时签名链接或未公开的素材写入仓库。

## 维护说明

以下流程交给 Codex。使用 PowerShell 7、Hugo、Git、GitHub CLI 和 Quarto。

- 使用 `pwsh -NoProfile -File scripts/site.ps1 -Action Sync` 快进同步 main，保留不重叠的本地编辑，按需更新主题，跳过构建。需要同步并完整检查时加 `-Full`。
- Check 执行正式构建并检查导航、历史章节入口和本地图片视频。成功后保留当前和两份近期构建。Preview 在本地启动含草稿的预览。
- Publish 只接收核对过的路径和提交说明。日常文章、素材和已有书籍更新走快速检查。新增书籍、修改结构或主题、迁移页面等自动执行完整检查，也可显式加 `-Full`。发布网站时核对对应提交的 Cloudflare Pages 状态及目标页面。若触发书籍工作流，等待 GitHub Actions 完成并同步机器人输出后验证最终提交。
- 六本书都使用 `books/<标识>/_quarto.yml` 登记章节。源稿、样式、参考文献及必要的小素材随 Git 同步。换电脑时克隆仓库并初始化主题子模块即可获取源项目。
- [书籍工作流](.github/workflows/publish-books.yml) 比对每本书的 Git 目录版本，在所有变更书籍通过检查后一次提交网页和编译记录。手动触发可重建全部书籍。模板更新时同步生成下载包。《货币经济学》网页沿用 R2，新增插图需确认相应公开地址可访问。
- 只在需要本地同步网页时运行 `./scripts/sync-book.ps1 -BookId intimate-relationships`，其他书使用相应目录名。旧网页会备份到 .site-work。日常发布由 GitHub Actions 编译。
