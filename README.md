# Image Viewer & GIF Player · PixPeek

Image viewer and GIF player: image preview for PSD, TIFF, AVIF, JPEG XL, camera RAW, PNG, JPG and WebP in the sidebar. A photo viewer, PSD viewer and RAW viewer. Step GIF and APNG frame by frame. Zoom, rotate, EXIF. Decoded locally.

![PixPeek in the DeepSeek Harness sidebar](packages/harness/screenshots/02-gif-en.png)

## Install

```bash
dsh plugin --profile web add dsh-image-photo-viewer-gif-player-psd-raw-pixpeek
```

Desktop app: replace `web` with `desktop`, or search for `PixPeek` in the plugin market.

## Features

Click an image file in DeepSeek Harness and it opens in the right sidebar, including formats the built-in preview cannot show. Try 5 files for free, then pay ¥19.9 once for lifetime access. Built-in examples do not count.

- **Formats**: PSD/PSB, TIFF, AVIF, JPEG XL, camera RAW (CR2, CR3, NEF, ARW, DNG, RAF, ORF, RW2, PEF and more), TGA, DDS, OpenEXR, Radiance HDR, JPEG 2000, QOI, PCX, PNM, plus PNG, JPEG, GIF, WebP, BMP, ICO and SVG. Illustrator `.ai` files saved with PDF compatibility open page by page.
- **Animations**: GIF, APNG and animated WebP play with pause, frame-by-frame stepping, a frame slider and 0.25x to 4x speed. The frame count and duration are shown.
- **Viewing**: zoom at the pointer, pan, fit to window, 100%, rotate, previous and next image of the same folder, the pages of a multi-page TIFF, and an info panel with dimensions, file size, bit depth and EXIF (camera, lens, exposure, date, GPS).
- **For the model**: an `image_info` tool that reads the format, size and EXIF of a local image.
- **Try the example** in the welcome hint opens two built-in examples; no file is needed.

PixPeek takes over PNG, JPEG, GIF, WebP, BMP, ICO and SVG as well. The built-in preview stays one click away in the viewer menu of the preview toolbar.

**HEIC / HEIF**: PixPeek does not include a decoder for these (the images are HEVC video frames). On macOS it asks the system's own converter (`sips`) and shows the result; on Windows and Linux it explains that the format needs support from the operating system.

**Limits**: EPS needs a PostScript interpreter, which is not included; only the preview stored inside an EPS file is shown. Camera RAW is developed with the camera's defaults. EXR and HDR are shown at 8 bits. Layered files show the merged image. Images over 120 megapixels (250 for formats the browser decodes) and files over 512 MB are not decoded; images over 40 megapixels are shown scaled down.

**Privacy**: images and their metadata are read and decoded on your computer by a page served from 127.0.0.1; they are never uploaded. Like the other Yunfan plugins, PixPeek sends anonymous usage counts (event names only, no file names or contents) and fetches the list of recommended plugins; `DO_NOT_TRACK=1` turns both off.

Decoders: the browser itself, ImageMagick compiled to WebAssembly without HEIC (LibRaw, libjxl, OpenEXR, libtiff and others) and PDF.js. Licenses are in `THIRD_PARTY_NOTICES.txt`.

https://zhiyuanv.com/pixpeek.html

## Example

Click any `.psd`, `.tif`, `.avif`, `.jxl`, `.cr3`, `.dng`, or `.gif` file in DeepSeek Harness to inspect it in the right sidebar with frame-by-frame GIF stepping and EXIF details, or install on the desktop profile:

```bash
dsh plugin --profile desktop add dsh-image-photo-viewer-gif-player-psd-raw-pixpeek
```

## Rebuilding the image decoder

`magick.wasm` in the package contains LibRaw (LGPL-2.1 / CDDL-1.0). How it was built, with exact versions, and the scripts to rebuild or replace it are in [`vendor/magick-wasm`](vendor/magick-wasm/README.md).

## 图片查看器与动图播放 · PixPeek

图片查看器与动图播放：看图软件式的图片预览与照片查看，支持PSD查看、TIFF、AVIF、JPEG XL、相机RAW照片和PNG、JPG、WebP。GIF逐帧播放、暂停、调速，可缩放、旋转、EXIF查看。本机解码不上传。

![DeepSeek Harness 侧栏里的 PixPeek](packages/harness/screenshots/01-gif-zh.png)

安装：`dsh plugin --profile web add dsh-image-photo-viewer-gif-player-psd-raw-pixpeek`（桌面版把 `web` 换成 `desktop`，或在插件市场搜索 PixPeek）。

在 DeepSeek Harness 里点一个图片文件，右侧栏就把它打开，包括自带预览看不了的格式。免费试用 5 次，之后一次支付 ¥19.9 开通终身会员，不自动续费。内置示例不计次。

- **格式**：PSD/PSB、TIFF、AVIF、JPEG XL、相机 RAW（CR2、CR3、NEF、ARW、DNG、RAF、ORF、RW2、PEF 等）、TGA、DDS、OpenEXR、Radiance HDR、JPEG 2000、QOI、PCX、PNM，以及 PNG、JPEG、GIF、WebP、BMP、ICO、SVG。Illustrator 的 `.ai` 文件（保存时勾了“创建 PDF 兼容文件”的）可以逐页看。
- **动图**：GIF、APNG、动态 WebP 可以暂停、逐帧、拖到任意一帧，0.25 到 4 倍速播放，并显示帧数和时长。
- **查看**：以指针为中心缩放、拖动平移、适应窗口、100%、旋转，同目录上一张和下一张，多页 TIFF 翻页；信息面板里有尺寸、文件大小、位深和 EXIF（相机、镜头、曝光、拍摄时间、位置）。
- **给模型用**：`image_info` 工具，读本机图片的格式、尺寸和 EXIF。
- 欢迎提示里的**体验示例**打开两张内置示例，不需要任何文件。

PNG、JPEG、GIF、WebP、BMP、ICO、SVG 也由 PixPeek 打开；想用自带预览，在预览工具栏的“打开方式”里点一下就换回去。

**HEIC / HEIF**：PixPeek 不带这种格式的解码器（里面的图像是 HEVC 视频帧）。在 macOS 上它请系统自带的转换程序（`sips`）转好再显示；在 Windows 和 Linux 上会说明这种格式需要系统支持。

**限制**：EPS 要 PostScript 解释器才能画，这里没有带，只显示 EPS 文件里自带的预览图。相机 RAW 按相机默认参数显影。EXR、HDR 按 8 位显示。分层文件只显示合并后的画面。超过 1.2 亿像素（浏览器自己能解的格式是 2.5 亿）或超过 512 MB 的文件不解码；超过 4000 万像素的图缩小后显示。

**隐私**：图片和元数据由本机 127.0.0.1 上的页面在你的电脑上读取和解码，不上传。和其他云帆插件一样，PixPeek 会发送匿名使用计数（只有事件名，没有文件名和内容），并获取推荐插件的清单；设置 `DO_NOT_TRACK=1` 可以都关掉。

解码用的是浏览器自身、编译成 WebAssembly 且不含 HEIC 的 ImageMagick（含 LibRaw、libjxl、OpenEXR、libtiff 等）和 PDF.js。许可证见 `THIRD_PARTY_NOTICES.txt`。

https://zhiyuanv.com/pixpeek.html

<!-- related-plugins:start (generated by scripts/sync-related-plugins.mjs; edit scripts/related-plugins.json instead) -->
## More plugins from Zhiyuan Vision · 同作者的其他插件

Free and paid DeepSeek Harness / VS Code / Cursor / Claude Code plugins from the same team. If this one helps, a ⭐ on its repository helps others find it. 同一团队的其他插件，觉得有用欢迎到仓库点个 ⭐。

- **[AI Notes & To-Do for Focus · NoteHandoff](https://github.com/gifts1912/ai-notes-memo-todo-agent-task-manager-notehandoff)** — AI笔记·待办·任务交接 · NoteHandoff
- **[Markdown Mindmap · Inkmap](https://github.com/gifts1912/markdown-mindmap-inkmap)** — Markdown 思维导图 · Inkmap
- **[AI Humanizer & Chinese Rewrite · PlainTone](https://github.com/gifts1912/ai-humanizer-chinese-rewrite-plaintone)** — 去AI味改写与文章润色 · PlainTone
- **[AI Slop UI Linter & WCAG Contrast · DomCraft](https://github.com/gifts1912/frontend-ui-design-linter-domcraft)** — 前端去AI味与UI规范检查 · DomCraft
- **[Git Diff Review & Split Commit · ClaimDiff](https://github.com/gifts1912/ClaimDiff)** — AI代码审查与Git拆分提交 · ClaimDiff
- **[AI Chat History & Session Handoff · WarmPass](https://github.com/gifts1912/ai-chat-history-resume-session-handoff-claude-code-codex-cursor-warmpass)** — AI 对话历史续聊与会话迁移 · WarmPass

<details>
<summary>All 64 plugins · 全部 64 个插件</summary>

- **[i18n Missing Keys & Locale Sync · GlotGrid](https://github.com/gifts1912/GlotGrid)** — 国际化漏翻检查与硬编码扫描 · GlotGrid
- **[Visual Regression & E2E Testing · ProofStage](https://github.com/gifts1912/ProofStage)** — 视觉回归测试与截图对比 · ProofStage
- **[Visual Data Pipeline & DAG Workflow · WireDag](https://github.com/gifts1912/WireDag)** — 可视化工作流与数据管道增量重跑 · WireDag
- **[Token Cost Estimate & Budget Limit · TokenLid](https://github.com/gifts1912/token-cost-budget-limit-tokenlid)** — Token费用预估与预算止损 · TokenLid
- **[Undo Delete & File Snapshot · UndoVault](https://github.com/gifts1912/undo-delete-file-snapshot-undovault)** — AI误删恢复与文件快照回滚 · UndoVault
- **[Secret Scan & SBOM License Check · ShipShield](https://github.com/gifts1912/ShipShield)** — 密钥泄露检查与代码安全扫描 · ShipShield
- **[Codebase Graph & Blast Radius · ArchLens](https://github.com/gifts1912/codebase-architecture-code-graph-dependency-impact-analysis-archlens)** — 代码依赖图与改动影响分析 · ArchLens
- **[ER Diagram & SQL Migration Risk · SchemaDock](https://github.com/gifts1912/SchemaDock)** — 数据库ER图与SQL迁移风险检查 · SchemaDock
- **[Citation & Reference Checker · CiteProof](https://github.com/gifts1912/citation-reference-checker-citeproof)** — 参考文献核查与虚假引用检查 · CiteProof
- **[Duplicate Invoice & Expense Report · InvoSift](https://github.com/gifts1912/invoice-duplicate-expense-report-invosift)** — 电子发票查重与报销表 · InvoSift
- **[Thesis Defense PPT & Slides · DefenseDeck](https://github.com/gifts1912/thesis-defense-ppt-defensedeck)** — 论文答辩PPT与开题报告PPT · DefenseDeck
- **[Research Paper & PDF Translator · PaperLucid](https://github.com/gifts1912/pdf-translator-research-paper-translation-bilingual-paperlucid)** — 英文论文翻译与PDF文献翻译 · PaperLucid
- **[Journal Figure & Three-Line Table · PaperPlot](https://github.com/gifts1912/scientific-figure-three-line-table-paperplot)** — 论文作图与三线表 · PaperPlot
- **[Thesis Format & Word Template · ThesisFit](https://github.com/gifts1912/thesis-format-word-template-thesisfit)** — 毕业论文排版与论文格式调整 · ThesisFit
- **[Resume Optimizer & JD Match · CVTailor](https://github.com/gifts1912/resume-optimizer-jd-match-cvtailor)** — 简历优化与JD岗位匹配 · CVTailor
- **[Payslip Generator & Payroll Split · PaySlice](https://github.com/gifts1912/payslip-payroll-split-payslice)** — 工资条拆分与工资表加密 · PaySlice
- **[Exam Paper Maker & Quiz Builder · ExamPress](https://github.com/gifts1912/exam-paper-quiz-builder-exampress)** — 试卷排版与题库组卷 · ExamPress
- **[Official Document Format & Gongwen · RedMast](https://github.com/gifts1912/gongwen-official-document-format-redmast)** — 公文排版与公文格式检查 · RedMast
- **[Tender Compliance & Bid Checker · BidMatch](https://github.com/gifts1912/tender-bid-checker-bidmatch)** — 标书检查与投标文件响应核对 · BidMatch
- **[Grade Analysis & Student Comments · GradeNote](https://github.com/gifts1912/grade-analysis-student-comments-gradenote)** — 成绩分析与学生评语生成 · GradeNote
- **[Shenlun Essay Grading & Feedback · ScoreLens](https://github.com/gifts1912/shenlun-essay-grading-scorelens)** — 申论批改与采分点分析 · ScoreLens
- **[WeChat Markdown & Article Format · WeLayout](https://github.com/gifts1912/wechat-markdown-article-format-welayout)** — 公众号排版与Markdown转公众号 · WeLayout
- **[Content Repurpose & Cross-Post · CrossPost](https://github.com/gifts1912/multi-platform-content-repurpose-crosspost)** — 一稿多发与公众号转小红书 · CrossPost
- **[Banned Words & Ad Compliance · PostGuard](https://github.com/gifts1912/banned-words-ad-compliance-postguard)** — 违禁词检测与广告法极限词 · PostGuard
- **[Writing Style & Content Analytics · PenPrint](https://github.com/gifts1912/writing-style-content-analytics-penprint)** — 写作风格学习与账号复盘 · PenPrint
- **[Sponsored Script & Brief Checker · BriefCheck](https://github.com/gifts1912/sponsored-script-brief-checker-briefcheck)** — 商单脚本检查与Brief核对 · BriefCheck
- **[Video to Notes & Lecture Notes · LectureTrace](https://github.com/gifts1912/video-to-notes-lecture-notes-course-summary-lecturetrace)** — 网课笔记与视频转讲义 · LectureTrace
- **[PDF, Word, Excel & PPT Viewer · DocPeek](https://github.com/gifts1912/pdf-word-excel-ppt-docx-wps-office-document-viewer-preview-docpeek)** — Office文档预览与PDF预览 · DocPeek
- **[Video Player & Audio Player · PlayPeek](https://github.com/gifts1912/video-audio-music-media-player-preview-playpeek)** — 视频播放器与音乐播放器 · PlayPeek
- **[Excel Data Cleaning & Pivot · SheetForge](https://github.com/gifts1912/SheetForge)** — Excel表格数据清洗与数据透视表 · SheetForge
- **[API Contract Drift & OpenAPI Mock · PactPulse](https://github.com/gifts1912/PactPulse)** — 接口调试与前后端联调 · PactPulse
- **[AI Refactor & Regression Guard · KeepFix](https://github.com/gifts1912/code-refactoring-regression-guardrail-git-bug-fix-keepfix)** — AI代码重构防回归与Bug修复保护 · KeepFix
- **[Software Copyright & Source Code · CopyReg](https://github.com/gifts1912/software-copyright-ruanzhu-copyreg)** — 软著申请材料与软著源代码整理 · CopyReg
- **[Figma to Code & Design QA · MockMend](https://github.com/gifts1912/figma-to-code-design-qa-mockmend)** — 设计稿还原度检查与Figma转代码 · MockMend
- **[PDF Binder & Bookmarks · DossierKit](https://github.com/gifts1912/pdf-binder-bookmarks-dossierkit)** — 职称评审材料组卷与PDF合并 · DossierKit
- **[Grant Proposal & Checklist · GrantProof](https://github.com/gifts1912/grant-proposal-review-grantproof)** — 基金申请书检查与形式审查 · GrantProof
- **[Research Flowchart & PPTX · ResearchMap](https://github.com/gifts1912/research-flowchart-pptx-researchmap)** — 科研技术路线图与可编辑PPT · ResearchMap
- **[Manuscript Data & Excel Check · DataProof](https://github.com/gifts1912/manuscript-data-check-dataproof)** — 论文数据核对与表文一致性检查 · DataProof
- **[Grant Budget & Justification · GrantBudget](https://github.com/gifts1912/grant-budget-calculator-grantbudget)** — 科研经费预算与预算说明 · GrantBudget
- **[Grant Number & Funding Check · GrantTrack](https://github.com/gifts1912/grant-number-funding-check-granttrack)** — 基金号核对与科研成果核验 · GrantTrack
- **[Statistics Check & P-value Review · StatProof](https://github.com/gifts1912/p-value-statistics-check-statproof)** — 论文统计复核与p值复算 · StatProof
- **[Scheduled Task Monitor · RunWatch](https://github.com/gifts1912/runwatch)** — 定时任务巡检 · RunWatch
- **[Word Mail Merge · BatchDoc](https://github.com/gifts1912/batchdoc)** — Word 批量套打 · BatchDoc
- **[Disk Space Monitor · DiskRadar](https://github.com/gifts1912/diskradar)** — 磁盘空间监控 · DiskRadar
- **[Assignment Submission Tracker · CollectCheck](https://github.com/gifts1912/collectcheck)** — 作业收交统计 · CollectCheck
- **[Manuscript Revision Review · RevisionCheck](https://github.com/gifts1912/revisioncheck)** — 论文返修核查 · RevisionCheck
- **[MCP Configuration Audit · ToolScope](https://github.com/gifts1912/toolscope)** — MCP 工具配置诊断 · ToolScope
- **[Agent Approval Inbox · ActionInbox](https://github.com/gifts1912/actioninbox)** — 智能体审批收件箱 · ActionInbox
- **[Demo Video Maker & Screen Recorder · DemoRedo](https://github.com/gifts1912/product-demo-video-maker-screen-recorder-demoredo)** — 产品演示视频制作与自动录屏 · DemoRedo
- **[Citation Impact Report · CiteFolio](https://github.com/gifts1912/citation-impact-report-citefolio)** — 论文查引与引用报告 · 引证簿 CiteFolio
- **[Next Prompt & Tab Completion · PromptWake](https://github.com/gifts1912/next-prompt-prediction-tab-completion-promptwake)** — 提示词预测与Tab补全 · PromptWake
- **[Lab Reports & Word Templates · LabReport](https://github.com/gifts1912/labreport)** — 实验报告整理与Word模板回填 · LabReport
- **[Equation Numbers & References · FormulaCheck](https://github.com/gifts1912/formulacheck)** — 公式编号与交叉引用检查 · FormulaCheck
- **[Thesis Consistency & Abstracts · ThesisSync](https://github.com/gifts1912/thesissync)** — 论文一致性检查与中英文摘要核对 · ThesisSync
- **[Mermaid to PPT & SVG · FigureBridge](https://github.com/gifts1912/figurebridge)** — Mermaid转PPT与流程图 · FigureBridge
- **[Project Defense & Code Map · ProjectDefense](https://github.com/gifts1912/projectdefense)** — 毕业设计答辩与源码核对 · ProjectDefense
- **[Reviewer Replies & Revisions · TutorReply](https://github.com/gifts1912/tutorreply)** — 盲审意见回复与论文修改说明 · TutorReply
- **[Research Code Packaging · ReproPack](https://github.com/gifts1912/repropack)** — 数学建模提交与科研代码打包 · ReproPack

</details>
<!-- related-plugins:end -->
