# 网站维护约定

这是 Hugo 网站，主题为 Git 子模块 `themes/hugo-ht`，中文/英文源稿分别位于 `content/cn`、`content/en`。正式网站为 https://yalinliu.org/，GitHub 为 WertherLiu/mysite，当前生产工作流程使用 main。

- 用户主要负责创作；接到“预览”“同步书籍”“发布”的请求后，主动执行对应工具并验证结果，无需让用户手动运行命令。
- 查看 Git 状态，区分当前任务与已有改动。保持作者语气、文章日期和 slug；不要自动更改 draft 状态来发布未指定的文章。
- 用项目级 layouts 和 static/css/custom.css 做主题定制；public 是构建输出。
- 使用 PowerShell 7。优先在已有的无配置会话直接调用脚本，另开进程用 `pwsh -NoProfile -File scripts/site.ps1 -Action ...`。涉及网络或写入 .git 时按运行环境申请所需权限，避免反复尝试受限命令。尽量一次调用，复用检查结果。
- “拉取”“同步 GitHub”默认运行 `./scripts/site.ps1 -Action Sync`，只取 main，检查并保留不重叠的本地编辑，快进后核对提交。无更新直接返回。主题缺失或版本变更时再更新子模块。遇到重叠、暂存改动或未推送提交先核对，禁止强制覆盖或自动清空、暂存、备份稿件。日常拉取不构建、不预览、不查部署。
- `-Action Preview` 启动含草稿的本地预览。`-Action Check` 独立执行完整检查。仅明确要求拉取后完整检查时使用 `-Action Sync -Full`。
- 书籍使用 `scripts/sync-book.ps1 -Source <源项目绝对路径> -BookId <稳定英文标识>`。脚本在临时副本中生成 HTML，替换该书的网站输出并保留旧文件备份。源项目路径由用户提供，不假定云端存在本地路径。
- 本地书籍路径登记在被 Git 忽略的 `books.local.json`。已登记书籍可只传 `-BookId`；用户说“亲密关系”时使用 `intimate-relationships`，不重复询问已有源稿位置。
- 用户说“发布某项内容”即授权在检查通过后提交和推送该项内容，无需重复确认。仅请求预览时不推送。
- 日常发布用 `./scripts/site.ps1 -Action Publish -Paths <明确的文件或目录列表> -Message <提交说明>`。普通文章、笔记、配图视频、已有书籍正文和常规同步默认快速发布。核对目标差异、草稿、网址、素材和远端状态，脚本按需读取 Hugo 内容目录。不额外跑 Check、全站预览或重复编译书籍。
- 新增书籍、调整主题或网站结构、修改导航与路由、迁移或删除页面等执行完整发布。脚本按路径和改动自动升级并说明原因。跨文件迁移等仅凭路径难以识别时主动加 `-Full`。完整发布只跑一次 Hugo 构建和全站链接检查。
- 有已暂存、未选中的改动或远端差异时，先核对并说明具体原因，不扩大提交范围，不强制推送。推送失败时保留本地提交，核对状态后重试，不重复提交。
- 推送成功不等于上线成功。查询对应提交的 Cloudflare 检查（例如 `gh api repos/WertherLiu/mysite/commits/<SHA>/check-runs`），并检查正式网址的目标页面。验证不了部署时明确报告“已推送，部署尚未验证”。
- `.site-work` 为本地构建及备份目录，被 Git 忽略。不要提交或发布它。源书稿需要另行备份。

## 创作目录与发布检查

- 作者只需提供内容和发布目标。负责同步、按学科归档、目录与媒体检查、按需预览、提交、部署验证。推送成功可先报告提交，再核对部署和目标页面。用户明确只要求推送到 GitHub 时核对推送结果即可。
- content/cn/study 的 mathematics、economics、finance、statistics、psychology、literature 由 notes 短代码自动列出有标题的笔记。新建分组时更新学习首页。检查全站 slug 唯一性和旧 URL。archive 保留历史原文与迁移入口，更新书籍正文时只改对应章节源文件。
- books 下两个仓库内项目用 Quarto 和 GitHub Actions。发布后等待相应工作流完成，核对机器人输出、同步最新 main，再验证最终提交的 Cloudflare 检查及线上页面。其余项目通过本地登记表同步。不得将 .lnk、私人路径或外部源稿批量加入公开仓库。
- 小素材按文章放在 static/images 和 static/videos，历史 image 链接由 Hugo 兼容。大素材用作者提供的 Cloudflare R2 公开地址，核对可访问性，不推送密钥、签名参数或大文件副本。
- .site-work 只自动清理符合脚本检查的旧 build 输出，保留当前与最近两份；任何 book 备份均保留。
