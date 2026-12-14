# OpenBook Aqua · 英文开卷速查册

简体中文 · [English](README.en.md)

**中文找考点，英文写答案。** OpenBook Aqua 是为英文开卷考试设计的 AI Skill，帮你把一整门课的资料整理成方便翻查、可以直接打印的 A4 速查册。

- **三种索引都能定位到栏**，按主题码查概念，按 A–Z 查英文术语，按题号找例题。电子版点目录跳转，纸质版按页码和栏位翻查。
- **中文提示和英文答案放在一起**，一眼就能看到易错条件、每个小问的完整答法和原题出处。
- **一套材料覆盖整门课**，从 PPT、Tutorial、Quiz、作业和往年卷中整理知识点与习题，还可按需加入公式表、图解、案例集和 PPT 精读卡。
- **一面 A4 能排下多道题**，横版三栏用水色标题带分隔考点，各栏独立调整字号。长公式和大图可改用双栏或通栏。
- **多册合订后也能随时补题**，整张题卡一起换栏或换页，页数不限。重新生成后，目录自动更新页码和栏位。
- **一次生成两套 PDF**，水色版用颜色突出标题，黑白高对比版用线条区分层次。两版共用一份可编辑的 Typst 源稿。

## 整页样张

这页改编自我的 CS5187《Vision and Image》复习笔记。一面 A4 排下六道题，从左到右依次是 NMS 与 LoG、Harris 角点判定与 SIFT 匹配、灰度共生矩阵与 RANSAC 采样计算。

[![CS5187 习题速查页，三栏各两题，包含中文提示、英文解答和计算步骤](docs/preview.webp)](docs/vision-color.pdf)

[水色 PDF](docs/vision-color.pdf) · [黑白 PDF](docs/vision-mono.pdf) · [样张源码](docs/vision.typ) · [排版模板](skills/openbook-3col-aqua/assets/sheet.typ)

想试试多页检索，可以打开 26 页的 FIFO / LRU 练习册（[水色版](docs/fifo-lru-color.pdf) · [黑白版](docs/fifo-lru-mono.pdf)）。点击目录里的 `C1` 跳到第 3 页右栏，再对照第 4 页的 `Q-01` 和 `Q-02`，看看为什么增加页框反而可能让 FIFO 缺页更多。

## 快速上手

### 1. 安装 Skill

如果已安装 Node.js，可以在终端运行以下命令。安装时选择你使用的 AI 助手。

```sh
npx skills add Y15BeTa/openbook-cheatsheet --skill openbook-3col-aqua --global
```

也可以[下载 Skill 压缩包](https://github.com/Y15BeTa/openbook-cheatsheet/releases/latest/download/openbook-3col-aqua.zip)，解压后把整个 `openbook-3col-aqua` 文件夹放进助手的 `skills` 目录。

生成 PDF 需要安装 [Typst CLI](https://github.com/typst/typst/releases)。模板默认使用 Songti SC、Heiti SC 和 Times New Roman，缺少这些字体时可按[字体配置指南](skills/openbook-3col-aqua/references/setup.md)换成本机字体。

### 2. 让助手整理课程资料

把课件和习题放进同一个文件夹，用 AI 助手打开它。把下面的文件名和考试要求换成自己的，就可以直接发送。

> 用 openbook-3col-aqua 整理 Lecture 3 和 Tutorial 2。考试允许带多页纸质资料，要求英文作答。请做一份带目录的知识点和习题合订册，保留讲义页码、原题号和小问。用中文标出检索词和易错条件，用英文逐问作答。没有官方解答的题请标明「自拟答案」。生成水色和黑白两套 PDF，并列出缺少材料的题目。

可以先做一册，也可以让助手在已有稿件里补题。更多组合见[册目菜单](skills/openbook-3col-aqua/references/modules.md)。

<details>
<summary>不用 AI 助手，直接在本地排版示例</summary>

安装 Typst 并配置字体后，[下载完整仓库](https://github.com/Y15BeTa/openbook-cheatsheet/archive/refs/heads/main.zip)并解压。在仓库根目录运行对应系统的命令，确保 `demo` 目录尚不存在。

**macOS / Linux**

```sh
sh skills/openbook-3col-aqua/scripts/build.sh --init demo example
sh skills/openbook-3col-aqua/scripts/build.sh demo
```

**Windows PowerShell**

```powershell
.\skills\openbook-3col-aqua\scripts\build.cmd --init demo example
.\skills\openbook-3col-aqua\scripts\build.cmd demo
```

打开 `demo/output/color/sheet.pdf` 或 `demo/output/mono/sheet.pdf` 查看[组合示例](skills/openbook-3col-aqua/assets/example/main.typ)。修改 `demo/main.typ` 后，只需再运行第二条命令。调整目录、栏宽和分页请参考[排版指南](skills/openbook-3col-aqua/references/spec.md)。

</details>

## 关于作者

我是 [Y15BeTa](https://github.com/Y15BeTa)，在香港城市大学读计算机科学硕士。准备英文开卷考试时，我希望凭一个熟悉的中文词就能找到考点，在同一栏里看到英文怎么写、哪些条件不能漏、原文在哪一页。OpenBook Aqua 就是按这个习惯设计的。
