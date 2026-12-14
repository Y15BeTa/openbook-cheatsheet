# OpenBook Aqua · 英文开卷速查册

简体中文 · [English](README.en.md)

**中文找考点，英文写答案。** `openbook-3col-aqua` 是为港硕英文开卷考试设计的 Agent Skill。它指导 AI 助手把课件、Tutorial、Quiz、作业和往年题整理成可编辑的 Typst 稿，一次生成水色与黑白两套 A4 横版 PDF。

[![CS5187 习题速查完整一面。左栏是 NMS 和 LoG，中栏是角点判据和 SIFT，右栏是共生矩阵与 RANSAC。](docs/preview.webp)](docs/vision-color.pdf)

[水色整页 PDF](docs/vision-color.pdf) · [黑白整页 PDF](docs/vision-mono.pdf) · [本页可编辑源码](docs/vision.typ) · [排版模板](skills/openbook-3col-aqua/assets/sheet.typ)

**一面 A4，三栏六道题。** 这页改编自我自己的 CS5187《Vision and Image》复习笔记。左栏比较 NMS 和 LoG 的判定方法，中栏演算角点判据、对照 SIFT 匹配结果，右栏手算灰度共生矩阵和 RANSAC 采样次数。题号沿用个人汇编，题干与解答均为改写，供复习参考。

**想看多页怎么查？** 下载 26 页的页面置换练习册（[水色版](docs/fifo-lru-color.pdf) · [黑白版](docs/fifo-lru-mono.pdf)）。在目录点 `C1`，或直接翻到第 3 页右栏。再对照第 4 页左栏 `Q-01` 和中栏 `Q-02`，就能看到为什么增加页框反而可能让 FIFO 缺页更多。

## 适合怎样的考试

如果允许携带多页纸质资料，而你习惯用中文回忆概念、用英文作答，这套模板尤其适合你。先按当次考试规定选择内容、页数和打印方式。模板本身没有固定页数上限。

| 考场上想做的事 | 册子里怎么找 |
| --- | --- |
| 记得中文概念，想确认英文表述 | 按主题码查定义、适用条件和反例。英文保留完整句，中文提示最容易漏掉的条件。 |
| 题干里有个词拿不准 | 按 A–Z 查指令动词、限定词和专业词，再回到对应知识点。 |
| 想找做过的同类题 | 按题号查题卡，对照原题动词、小问、英文答案和出处。 |
| 考前又补了一份 Tutorial | 编辑源稿后重新构建，目录跟随页码和栏位更新。PDF 可以点，打印后可以直接翻。 |

## 用 AI 助手整理课程材料

准备好 Node.js 和 `npx` 后，在终端运行下面的 [Skills CLI](https://github.com/vercel-labs/skills) 命令，即可跨项目使用。

```sh
npx skills add Y15BeTa/openbook-cheatsheet --skill openbook-3col-aqua --global
```

手动安装可下载并解压 [Skill 压缩包](https://github.com/Y15BeTa/openbook-cheatsheet/releases/latest/download/openbook-3col-aqua.zip)。把 [openbook-3col-aqua 文件夹](skills/openbook-3col-aqua) 整个复制到客户端的 skills 目录。生成 PDF 还需要 [Typst 和字体](skills/openbook-3col-aqua/references/setup.md)。建议把私人课程资料放在仓库外的独立工作目录，在那里打开助手，试试这段话。

> 用 openbook-3col-aqua 整理当前目录的 Lecture 3 和 Tutorial 2。考试允许多页纸质资料，英文作答。先做知识点和习题卡，保留讲义页码、原题号和小问。中文只提示检索词和易错条件，英文写出可独立使用的答案。没有官方答案的地方标为自拟。生成带目录的水色版和黑白版，告诉我还有哪些题缺材料。

可以只要一册，也可以增补旧稿。更多选项见[册目菜单](skills/openbook-3col-aqua/references/modules.md)。助手负责读材料和写稿，下面的脚本只排版已有的 Typst 稿。

## 不用 AI，直接跑示例

安装 [Typst CLI](https://github.com/typst/typst/releases)，用 `typst --version` 和 `typst fonts` 检查环境。默认字体是 Songti SC、Heiti SC 和 Times New Roman。缺字体时先按[字体配置](skills/openbook-3col-aqua/references/setup.md)指定本机已有字体。排版无需 Node.js 或 Python。

[下载完整仓库](https://github.com/Y15BeTa/openbook-cheatsheet/archive/refs/heads/main.zip)并解压，在仓库根目录执行。`demo` 必须是新目录。

```sh
sh skills/openbook-3col-aqua/scripts/build.sh --init demo example
sh skills/openbook-3col-aqua/scripts/build.sh demo
```

Windows PowerShell 使用以下命令。

```powershell
.\skills\openbook-3col-aqua\scripts\build.cmd --init demo example
.\skills\openbook-3col-aqua\scripts\build.cmd demo
```

默认生成[6 页组合示例](skills/openbook-3col-aqua/assets/example/main.typ)。打开 `demo/output/color/sheet.pdf` 或 `demo/output/mono/sheet.pdf`，改一条 `demo/main.typ` 里的英文答案，再执行第二条命令即可看到变化。每套还附逐页 PNG、分栏指标 `metrics.json` 和索引位置 `layout.json`。

如果想直接复现首页的三栏六题样张，使用默认字体，在仓库根目录执行下面两条命令。

```sh
typst compile --root . docs/vision.typ vision-color.pdf
typst compile --root . --input theme=mono docs/vision.typ vision-mono.pdf
```

| 想做什么 | 如何调整 |
| --- | --- |
| 从一条笔记开始 | 初始化时去掉 `example`，把 `demo` 换成新的项目目录名。 |
| 只出黑白版 | 在构建命令末尾加 `mono`。大册子可设置环境变量 `OPENBOOK_PNG=0` 跳过 PNG。 |
| 短册也要目录 | 在 `sheet` 中指定 `toc: true`。默认在正文超过 12 页且有索引项时生成。 |
| 放大图或合订多册 | 用 `wide` 排两栏、`full` 排通栏、`series` 合订，详见[版式与接口](skills/openbook-3col-aqua/references/spec.md)。 |

## 打印前检查

`flow` 按完整内容块换栏换页，`slides` 每页排两张精读卡。每栏独立调整基准字号，默认 9.5–10.5 pt。单块超高时请拆题或换宽栏。构建会检查缺失字体、重复代码、失效引用和双主题索引位置。黑白主题保留原图颜色，需要时可[指定黑白配图](skills/openbook-3col-aqua/references/figures.md)。打印前请复核长公式、图片小字、答案和出处，见[验收清单](skills/openbook-3col-aqua/references/verify.md)。

在 macOS 和 Typst 0.15.1 上，两套 26 页自拟练习的 82 个目录链接均已逐一核对，66 道题的计算过程已独立复算。另用 100 个主题和 101 张幻灯片卡片完成双主题各 72 页的分页测试。可在仓库根目录运行 `python3 tests/regression.py` 复查排版与异常处理。Windows 原生构建及实体打印仍待验证。

## 关于作者

我是 [Y15BeTa](https://github.com/Y15BeTa)，在香港城市大学读计算机科学硕士。做这个工具，源于我准备英文开卷考试时的一个需求。我想用熟悉的中文线索找到一道题，再从同一栏里看到英文怎么写、哪些条件不能漏、去哪里核对原文。这个个人项目也分享给有相同学习习惯的同学。

感谢 [inscripoem/skills 的 dense-cheatsheet](https://github.com/inscripoem/skills/tree/main/skills/dense-cheatsheet) 提供 Typst 模板、逐栏二分适配字号和构建自检的设计思路。OpenBook Aqua 围绕多页合订、双语检索和双主题打印展开。

遇到排版问题，欢迎在 Issues 附上操作系统、Typst 版本、报错和最小可复现的自拟例子。请把私人课件和试卷留在本地。
