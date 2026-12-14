# OpenBook Aqua · 英文开卷速查册

简体中文 · [English](README.en.md)

**中文找考点，英文写答案。** OpenBook Aqua 是为英文开卷考试设计的 AI Skill，帮你把一整门课的资料整理成方便翻查、可以直接打印的 A4 速查册。

- 🔍 **编号清楚，查题到栏**｜按主题码、题号或 A–Z 词表检索。PDF 可点目录跳转，纸质版可按页码和栏位翻查。
- 📚 **按需选册，自由组合**｜知识点汇编、习题集、单词表、PPT 精读、英文答题句型、公式表、画图步骤和案例集。
- 🗂️ **同一考点，集中查阅**｜把本地和在线的课件、习题、Quiz、作业与往年卷按考点归类，合并重复内容，保留原题号和出处。
- 🎨 **三栏紧凑，题答相邻**｜A4 横版逐栏调整字号，尽量让题干和答案留在同一栏。超长题按小问续排。
- 📖 **考前补题，旧册也能用**｜重排时保留原编号，自动更新目录。已经打印的册子可以单独做补页。
- 🖨️ **按用途选版本**｜屏幕阅读或彩印选水色版，黑白打印选高对比版。同一份稿件随时可以换版。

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

手动安装时，[下载仓库](https://github.com/Y15BeTa/openbook-cheatsheet/archive/refs/heads/main.zip)并解压，把 `skills/openbook-3col-aqua` 整个文件夹复制到助手的 `skills` 目录。

生成 PDF 需要安装 [Typst CLI](https://github.com/typst/typst/releases)。模板默认使用 Songti SC、Heiti SC 和 Times New Roman，缺少这些字体时可按[字体配置指南](skills/openbook-3col-aqua/references/setup.md)换成本机字体。

### 2. 让助手整理课程资料

用 AI 助手打开课程文件夹，按需附上课程链接。助手会先清点 PPT、Tutorial、Quiz、作业和往年卷，再按考点整理。在线资料需要助手有访问权限。

> 用 openbook-3col-aqua 整理 Lecture 3 和 Tutorial 2。考试允许带多页纸质资料，要求英文作答。请做一份带目录的知识点和习题合订册，保留讲义页码、原题号和小问。用中文标出检索词和易错条件，用英文逐问作答。没有官方解答的题请标明「自拟答案」。我用黑白打印机，只出黑白版 PDF，并列出缺少材料的题目。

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

## 关于作者

我是 [Y15BeTa](https://github.com/Y15BeTa)，在香港城市大学读计算机科学硕士。准备英文开卷考试时，我希望凭一个熟悉的中文词就能找到考点，在同一栏里看到英文怎么写、哪些条件不能漏、原文在哪一页。OpenBook Aqua 就是按这个习惯设计的。
