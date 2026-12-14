# 版式与接口

`assets/sheet.typ` 是唯一完整模板。仓库示例的同名文件只转发导入。`--init` 将完整模板复制到目标项目，使项目可以离线独立构建。页面参数和主题色以模板常量为准。

## 页面

A4 横版 297 × 210 mm。默认左 13、右 5、上 12、下 7 mm。`duplex: true` 将左右改为内外边距，按左侧装订镜像。栏间距 4 mm。三栏宽约 90.33 mm，两栏宽 137.5 mm，整版内容宽 279 mm。`entry` 左轨 21 mm，与正文相隔 1.6 mm。

每个 `main.typ` 调一次 `sheet`，可混排下列页面。生成册数与页数无固定上限。页眉按 PDF 的实际页序计数，含目录页。目录默认在有索引项且正文超过 12 页时生成。`toc: true` 强制开启，`toc: [标题]` 自定义标题，`toc: false` 关闭。每栏默认 20 条，长标题可调低 `rows`。目录按正文顺序排列，按三栏分配，超出容量自动增加目录页。

```typst
#import "sheet.typ": *
#let cards = (
  topic("A1", [判断标准])[
    #entry(hint: [条件], en: [State the metric and the bound.], src: [L1 p.5])
  ],
  topic("Q-01", [应用])[
    #entry(hint: [提问], en: [Is “fast” measurable?])
    #answer(numbered: false)[No. It specifies neither a metric nor a bound.]
    #points([两个缺失条件，见 #jump("A1")])
  ],
)
#sheet(flow([Review], [自拟题], cards), toc: true)
```

| 用法 | 行为 |
|---|---|
| `flow(title, sub, items, columns: 3)` | 传内容数组，按最小字号试排，放不下的整个块移到下一栏，再自动换页。支持 1–3 栏。把字母标题和首个词条合为一个块。 |
| `side(title, sub, a, b, c)` | 手动三栏。适合要求左右对照的问题。 |
| `wide(title, sub, a, b)` / `full(title, sub, a)` | 手动两栏或整版。图的宽高都要能容纳。 |
| `slides(title, sub, cards)` | 一栏一卡，每页两卡，奇数末页留空右栏。传入 `slidecard` 数组。 |
| `sheet(..series((p1, p2), (p3,)), toc: true)` | 每个数组一册，自动显示册序和总册数，整套共用连续页码。 |

### 题卡与留白

- 一题一块。题干、各小问的英文回答、解析与必要配图放在同一个 `topic` 内，整题作为 `flow` 的一个元素。余高不足时整题移到下一栏或下一页。避免题干单独落在栏底，图和图注一起移动。
- 单题超过一整栏时，先试双栏或通栏。仍超高才沿小问边界拆为续卡，例如 `Q7`、`Q7b`。续卡保留原题号、必要条件和单位，标明「续」并用 `jump` 双向关联。每个小问与解答同放，计算中途不截断。需要作者决定拆分位置，模板遇到超限会报错。
- 先看非末页的稀疏栏。允许调整顺序时，可用同主题的短题填空，保留题号和前后依赖。留白与拆题冲突时优先保留完整题卡。

**字号与高度**。每栏先试 10.5 pt，放不下时二分到默认下限 9.5 pt。`minimum`、`maximum` 可覆盖。紧凑模式允许最低基准 8 pt，先检查小字和数学上下标。来源、图注采用固定 8 pt。基准字号不等于所有文字的最小字号。单个块过高或指定栏过满时构建报错，请拆块或换宽栏。算法保留完整主题和题卡，不会把一个超长段落截成两半。

**主题**。`color` 使用浅水色标题带、深蓝标题和深色正文。`mono` 使用全黑文字、无底纹和 1.1 / 0.5 pt 上下线。两版共用相同间距与分页逻辑。图片可单独提供黑白变体。

## 内容积木

- `topic("A1", [标题], src: [L2 p.4])[...]` 定义索引目标。`entry(hint: [...], en: [...], zh: [...], src: [...], flag: true)` 添加易错标志，各字段按需填写。
- `answer([First.], [Second.])` 编号列举，连贯段落用 `answer(numbered: false)[...]`。`points([条件], [依据])` 写检查要点。公式、图解步骤、案例按[组合示例](../assets/example/main.typ)写在 `topic` 里。
- `letter("A", note: [2 条])` 登记字母。`vocab([assume], [假定], pos: [v.], src: [Q-01])` 写词条。按字母顺序供稿，字母在同一本书只登记一次。
- `fig("figures/x.svg", width: 90%, caption: [自绘])` 只接收大于零且不超过 100% 的百分比，另见[图片规范](figures.md)。
- `slidecard(3, [题目], code: "L2-S3", src: [L2 p.3], img: "figures/x.svg", en: [...], zh: [...], qs: ([...],))` 默认代码 `S3`。多讲使用同一页号时指定唯一 `code`。`img`、`mono` 支持同项目相对路径或已读入的图片数据。
