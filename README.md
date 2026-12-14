# OpenBook Aqua · 英文开卷速查册

简体中文 · [English](README.en.md)

**中文找考点，英文写答案。** OpenBook Aqua 是一款为习惯用中文复习、用英文作答的同学设计的 AI Skill。它能把一整门课的资料整理成可打印的 A4 速查册，尤其适合对携带资料没有页数限制的英文开卷考试。

- 🔍 **查到一个词，就能找到原理和例题**｜单词表和考点索引都标出相关知识点和题号，做题时也能按编号回查原理。合订 PDF 里点编号跳转，分册时按册名和编号翻查。
- 📚 **按需选册，自由组合**｜知识点汇编、习题集、单词表、PPT 精读、英文答题示例、公式表、画图示例和案例库。
- 🗂️ **同一考点，集中查阅**｜按考点合并课件、Tutorial、Quiz、作业、往年卷等资料，去除重复内容，保留原题号和出处。
- 🎨 **三栏紧凑，题答相邻**｜A4 横版逐栏调整字号，尽量让题干和答案留在同一栏。超长题按小问续排。
- 📖 **随时补充，方便维护**｜重排时保留原编号，自动更新目录。已经打印的册子可以单独做补页。
- 🖨️ **水色优美，黑白清晰**｜屏幕阅读或彩印选水色版。黑白打印建议选高对比黑白版，避免浅色标题印出来太淡，翻查更清楚。

## CS5187 期末速查 · 从一个词找到一道题

我根据 2026 年 12 月 CS5187《Vision and Image》的考后回忆选了四个考点，把**卷积、池化、纯平移最小二乘和 Harris 角点检测**拆成 15 个小问。题目、数据和解答均为自拟练习。

**试试跨册查找**　[水色合订 PDF](docs/cs5187-book-color.pdf) · [黑白合订 PDF](docs/cs5187-book-mono.pdf)

下载后，在第 1 页的词表里找到 **pooling（池化）**。点 `K3` 看最大池化与平均池化的区别，或点 `P1` 直接看例题和英文解答。做题时忘了原理，点题目右上角的 `K3` 就能回去。

[![从词表 pooling 查到 K3 池化原理和 P1 图解例题，题目右上角的 K3 可返回原理](docs/cs5187-nav.webp)](docs/cs5187-book-color.pdf)

### 习题页预览 · 一面 A4 放下 15 个小问

**水色版 · 屏幕阅读与彩印**　[打开 PDF](docs/cs5187-color.pdf)

[![CS5187 水色版，左栏图解卷积核翻转，中栏对照两种池化并计算平移，右栏用窗口示意图和特征值判断角点](docs/cs5187-color.webp)](docs/cs5187-color.pdf)

**黑白版 · 打印与复印**　[打开 PDF](docs/cs5187-mono.pdf)

[![CS5187 黑白版，用黑底白字标记计算窗口，保留相同的 15 个小问、公式和英文答案](docs/cs5187-mono.webp)](docs/cs5187-mono.pdf)

[词表与知识点源码](docs/cs5187-index.typ) · [习题与合订源码](docs/cs5187.typ) · [排版模板](skills/openbook-3col-aqua/assets/sheet.typ)

### 更多样张

- **计算机视觉** · 改编自我的 CS5187 复习笔记，一页六道题，含角点判定、特征匹配和采样计算。[整页预览](docs/preview.webp) · [水色 PDF](docs/vision-color.pdf) · [黑白 PDF](docs/vision-mono.pdf) · [源码](docs/vision.typ)
- **多页检索** · 打开 26 页 FIFO / LRU 练习册，点击目录里的 `C1` 跳到第 3 页右栏，再对照第 4 页的 `Q-01` 和 `Q-02`。[水色 PDF](docs/fifo-lru-color.pdf) · [黑白 PDF](docs/fifo-lru-mono.pdf)
- **四种册目** · 用同一组邮件分类数据展示英文答题、公式表、画图方法和案例分析。[水色 PDF](docs/guides-color.pdf) · [黑白 PDF](docs/guides-mono.pdf) · [源码](skills/openbook-3col-aqua/assets/guides.typ)

## 快速上手

### 1. 安装 Skill

如果已安装 Node.js，可以在终端运行以下命令。安装时选择你使用的 AI 助手。

```sh
npx skills add Y15BeTa/openbook-cheatsheet --skill openbook-3col-aqua --global
```

手动安装时，[下载仓库](https://github.com/Y15BeTa/openbook-cheatsheet/archive/refs/heads/main.zip)并解压，把 `skills/openbook-3col-aqua` 整个文件夹复制到助手的 `skills` 目录。

生成 PDF 需要安装 [Typst CLI](https://github.com/typst/typst/releases)。模板默认使用 Songti SC、Heiti SC 和 Times New Roman，缺少这些字体时可按[字体配置指南](skills/openbook-3col-aqua/references/setup.md)换成本机字体。

### 2. 让助手整理课程资料

打开课程文件夹，告诉助手学校和课程代码。整理整门课时，能联网的助手还会自动查找学校官网、教师主页和 GitHub 上的公开资料。只想用手头材料时，加一句「只用本地文件」即可。

[来源标注](skills/openbook-3col-aqua/references/sources.md)会把题目和解答分开写。例如 `T02 Q3(b)` 表示第 2 份 Tutorial 的第 3 题第 (b) 问，`自拟答案 · 据 L03 幻灯片12` 表示解答依据第 3 讲第 12 张幻灯片推导。

> 用 openbook-3col-aqua 整理 Lecture 3 和 Tutorial 2。考试允许带多页纸质资料，要求英文作答。请把 A–Z 单词表、知识点和习题合订成一份带目录的 PDF。给重点词标出对应的知识点和例题编号，让例题也能点回知识点。保留讲义页码、原题号和小问。用中文标出检索词和易错条件，用英文逐问作答。没有官方解答的题请标明「自拟答案」。我用黑白打印机，只出黑白版 PDF，并列出缺少材料的题目。

选[册目](skills/openbook-3col-aqua/references/modules.md)时可以直接说「只要水色版」「只要黑白版」或「两版都要」。新项目没指定时先出水色版。已有稿件可以直接说「沿用原编号，补上 Quiz 3」或「保留已印的册子，只做补页」。

<details>
<summary>不用 AI 助手，直接在本地排版示例</summary>

安装 Typst 并配置字体后，[下载完整仓库](https://github.com/Y15BeTa/openbook-cheatsheet/archive/refs/heads/main.zip)并解压。在仓库根目录运行对应系统的命令，确保 `demo` 目录尚不存在。

**macOS / Linux**

```sh
sh skills/openbook-3col-aqua/scripts/build.sh --init demo example
sh skills/openbook-3col-aqua/scripts/build.sh demo color
```

**Windows PowerShell**

```powershell
.\skills\openbook-3col-aqua\scripts\build.cmd --init demo example
.\skills\openbook-3col-aqua\scripts\build.cmd demo color
```

打开 `demo/output/color/sheet.pdf` 查看[组合示例](skills/openbook-3col-aqua/assets/example/main.typ)。修改 `demo/main.typ` 后，只需再运行第二条命令。把 `color` 换成 `mono` 可单独生成 `demo/output/mono/sheet.pdf`，两版都要时用 `color mono`。调整目录、栏宽和分页请参考[排版指南](skills/openbook-3col-aqua/references/spec.md)。

</details>

## 公式怎么写？

可以把含 LaTeX 公式的笔记直接交给助手。助手会把公式转写成 Typst 数学语法，例如 `\frac{a}{b}` 写成 `$frac(a, b)$`。手写 `.typ` 文件时直接用 Typst 语法，无需安装 LaTeX。[查看公式表示例](skills/openbook-3col-aqua/assets/guides.typ)

## 欢迎反馈

哪些地方帮你节省了翻找时间？哪些步骤用起来不顺手？欢迎在 [GitHub Issues](https://github.com/Y15BeTa/openbook-cheatsheet/issues) 分享使用体验、报告问题或提出想法，一起把这本速查册做得更好。遇到排版问题时，附一张隐去个人信息的局部截图就很有帮助。

## 关于作者

我是 [Y15BeTa](https://github.com/Y15BeTa)，在香港城市大学读计算机科学硕士。准备英文开卷考试时，我希望凭一个熟悉的中文词就能找到考点，在同一栏里看到英文怎么写、哪些条件不能漏、原文在哪一页。OpenBook Aqua 就是按这个习惯设计的。
