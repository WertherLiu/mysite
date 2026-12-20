# 写作与发布

## 写作入口

| 要修改的内容 | 打开这里 |
| --- | --- |
| 中文首页、关于 | [首页](content/cn/_index.md) · [关于](content/cn/about/_index.md) |
| 博客、文章 | [博客](content/cn/posts/) · [文章](content/cn/article/) |
| 学习笔记 | [数学](content/cn/study/mathematics/) · [经济学](content/cn/study/economics/) · [金融](content/cn/study/finance/) |
| 英文站 | [英文源稿](content/en/) |
| 财务会计、产业组织理论 | [会计章节](books/financial-accounting/chapters/) · [产业组织章节](books/industrial-organization/chapters/) |
| 亲密关系、货币经济学、从卡夫卡到昆德拉、书籍模板 | 在本机资源管理器中打开 books 下的快捷方式 |
| 本地素材 | [图片](static/images/) · [视频](static/videos/) |

日常只需写正文。可以直接告诉 Codex “预览这篇文章”“同步 GitHub 最新内容”或“发布我刚改的金融笔记并检查上线结果”。指定内容后由 Codex 整理日期、标题、网址、目录、素材和发布范围，保留作者原稿及草稿状态。

### 单篇笔记和书籍

学习页按文件夹列出有标题的笔记。正式构建排除草稿，预览包含草稿。笔记的公开地址为 /study/加上 slug，未指定时用文件名。不同学科也要避免重名。新增学科由 Codex 在 [学习首页](content/cn/study/_index.md) 加入分组。

已经收入书籍的内容请改 chapters 下的 .qmd。archive 仅保留旧网址、会计迁移入口和产业组织的历史原文。书籍网页位于 static/books，由程序生成。网站的 public 和 .site-work 都不用编辑。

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
- 两本仓库内书籍由 GitHub Actions 编译。新增章节要在 _quarto.yml 登记。原始章节映射用于验证旧链接。
- 另外四个项目由 books.local.json 定位。scripts/book-shortcuts.ps1 可在 Windows 重建入口，scripts/sync-book.ps1 -BookId 标识 可在副本中编译并备份旧网页。快捷方式和登记表不随 Git 上传，独立源稿仍需单独备份。
