// openbook-3col-aqua — A4 横版三栏开卷材料版式（水色 / 黑白双主题）
// 数值来源：CS5351 开卷材料 v0.7（pgSz / pgMar / cols 实测）+ CS5187 知识点汇编实测配色。
// 依赖：只需 Typst。换课程只改 main.typ；版式数值只改本文件。
//
// 主题切换（构建时）：
//   --input theme=color   → 水色，彩色打印
//   --input theme=mono    → 黑白高对比，实际效果请试印（默认 color）
// 内容完全不变，配色、表头带和线宽不同，可指定黑白配图。

// ---------- 主题 ----------
#let theme-name = sys.inputs.at("theme", default: "color")
#let themes = (
  color: (
    ink: rgb("1A2430"),      // 英文正文
    zh: rgb("5D6B79"),       // 中文解释、来源
    title: rgb("1B4F8A"),    // 主题标题、页眉、页码
    accent: rgb("1B5699"),   // 加粗强调
    band: rgb("DEE9F6"),     // 表头带底
    band-text: rgb("1B4F8A"),
    band-stroke: none,
    rule: (0.8pt + rgb("1B4F8A")),   // 页眉下的分隔线
    edge: rgb("CBD6E3"),
    flag: rgb("B03A2E"),     // 易错标记
  ),
  mono: (
    ink: rgb("000000"),
    zh: rgb("000000"),       // 复印效果需试印，靠字号区分层级
    title: rgb("000000"),
    accent: rgb("000000"),
    band: none,              // 不用底纹：省墨，扫描不脏
    band-text: rgb("000000"),
    band-stroke: (top: 1.1pt + rgb("000000"), bottom: 0.5pt + rgb("000000")),
    rule: (1.2pt + rgb("000000")),
    edge: rgb("000000"),
    flag: rgb("000000"),
  ),
)
#let P = themes.at(theme-name)

// ---------- 版面（A4 横版 297×210mm）----------
#let page-w   = 297mm
#let page-h   = 210mm
#let m-left   = 13mm   // 装订留白，明显大于右侧
#let m-right  = 5mm
#let m-top    = 12mm
#let m-bottom = 7mm
#let gutter   = 4mm    // 三栏间距
#let rail     = 21mm   // 列内左侧中文线索轨
#let col-w    = (page-w - m-left - m-right - 2 * gutter) / 3  // ≈90.33mm
#let col-h    = page-h - m-top - m-bottom - 32pt             // 扣除页眉带

// ---------- 字体（可用 --input 覆盖）----------
#let cjk   = sys.inputs.at("cjk",   default: "Songti SC")
#let hei   = sys.inputs.at("hei",   default: "Heiti SC")
#let latin = sys.inputs.at("latin", default: "Times New Roman")
#let body-font = (latin, cjk)
#let lead = .36em

// Keep anchors in the actual header so they follow the printed item.
#let mark(code, title) = {
  assert(type(code) == str and code.trim() != "", message: "索引代码须为非空字符串")
  [#metadata((code: code, title: title))<ob-item>]
}

// ---------- 一条条目：左中文线索 / 右英文短句 + 中文解释 ----------
// 用普通段落流，不用 block 堆叠：避免 100% 宽度在 grid 里测不准导致压行。
#let entry(hint: [], en: [], zh: [], src: none, flag: false) = grid(
  columns: (rail, 1fr),
  column-gutter: 1.6mm,
  align: (left + top, left + top),
  block(width: rail, {
    set text(size: .92em, fill: P.title, font: (hei, cjk), weight: "bold", lang: "zh")
    set par(leading: .34em, spacing: .3em)
    hint
  }),
  {
    set text(font: body-font, fill: P.ink, lang: "en")
    set par(leading: lead, spacing: .72em, justify: false)
    if flag { text(fill: P.flag, weight: "bold")[■ ] }
    en
    if zh != [] or src != none {
      parbreak()
      set text(size: .875em, font: (cjk,), fill: P.zh, lang: "zh")
      zh
      if src != none {
        h(.3em)
        text(size: 8pt, fill: P.zh)[<#src>]
      }
    }
  },
)

// ---------- 主题块：表头带（右侧可放主题级来源）+ 条目 ----------
#let topic(code, title, src: none, ..items) = block(
  width: 100%, breakable: false,
  above: .75em, below: .1em,
  stack(
    spacing: .42em,
    block(
      width: 100%, fill: P.band, stroke: P.band-stroke,
      inset: (x: .42em, y: .3em),
      grid(
        columns: (auto, 1fr, auto),
        align: (left + horizon, left + horizon, right + horizon),
        column-gutter: .55em,
        text(size: .86em, fill: P.band-text, font: (hei,), weight: "bold", lang: "en")[#mark(code, title)#code],
        text(size: .97em, fill: P.band-text, font: (hei, cjk), weight: "bold", lang: "zh")[#title],
        if src != none { text(size: 8pt, fill: P.zh, font: (hei, cjk))[#src] },
      ),
    ),
    ..items.pos(),
  ),
)

// ---------- 答案块：可直接抄的英文，按小问编号（编号=读者要数数）----------
#let answer(numbered: true, ..items) = block(
  width: 100%, above: .5em, below: .3em,
  stroke: (left: 1.8pt + P.accent),
  inset: (left: .75em, y: .12em),
  {
    set text(font: body-font, size: 1em, fill: P.ink, lang: "en")
    set par(leading: lead, spacing: .4em, justify: false)
    assert(items.pos().len() > 0, message: "答案不能为空")
    if not numbered {
      stack(spacing: .42em, ..items.pos())
    } else {
      grid(
      columns: (auto, 1fr), column-gutter: .45em,
      row-gutter: .42em,
      ..items.pos().enumerate().map(((i, it)) => (
        text(weight: "bold", fill: P.accent)[#(i + 1).],
        it,
      )).flatten(),
      )
    }
  },
)

// ---------- 得分点：短语清单，不编号 ----------
#let points(..items) = block(
  width: 100%, above: .3em, below: .2em,
  {
    set text(font: (cjk,), size: .86em, fill: P.zh, lang: "zh")
    set par(leading: .34em, spacing: .2em)
    grid(
      columns: (1em, 1fr),
      row-gutter: .38em,
      ..items.pos().map(it => ([▸], it)).flatten(),
    )
  },
)

// ---------- 图：来自 PPT 截图，宽度不超栏宽，图内字≈正文 ----------
#let fig(path, caption: [], width: 100%, mono: none) = block(
  width: 100%, above: .55em, below: .55em, breakable: false,
  align(center, {
    assert(type(width) == ratio and width > 0% and width <= 100%, message: "fig width 必须为 0–100% 之间的正百分比，跨栏请用 full()")
    image(if theme-name == "mono" and mono != none { mono } else { path }, width: width)
    if caption != [] {
      linebreak()
      text(size: 8pt, fill: P.zh, font: (cjk,), lang: "zh")[#caption]
    }
  }),
)

// ---------- 单词表：字母分节 + 紧凑词条（横版三栏共用）----------
#let letter(L, note: none) = block(
  width: 100%, above: .55em, below: .12em, breakable: false,
  stack(
    spacing: .1em,
    block(width: 100%, {
      set text(size: 1.02em, weight: "bold", fill: P.title, font: (hei,))
      mark(L, [词表 · #L])
      L
      if note != none { h(.5em); text(size: 8pt, fill: P.zh, weight: "regular", font: (cjk,))[#note] }
    }),
    line(length: 100%, stroke: .45pt + P.title),
  ),
)

// 词条：word pos 中文 来源，一行尽量塞满
#let vocab(word, zh, pos: none, src: none, flag: false) = block(
  width: 100%, above: .34em, below: .02em,
  {
    set text(size: 1em, font: body-font, fill: P.ink, lang: "en")
    set par(leading: .22em, spacing: 0em, justify: false)
    if flag { text(fill: P.flag, weight: "bold")[▪] }
    text(weight: "bold")[#word]
    if pos != none { text(size: 8pt, style: "italic", fill: P.zh)[ #pos] }
    text(size: .9em, fill: P.zh, font: (cjk,), lang: "zh")[ #zh]
    if src != none { h(.22em); text(size: 8pt, fill: P.accent)[#src] }
  },
)

// ---------- PPT 逐页精读：一页一张卡（截图 + 中英解析 + 可能考题）----------
#let slidecard(n, title, src: none, img: none, mono: none, code: none, en: [], zh: [], qs: ()) = block(
  width: 100%, above: .45em, below: .35em, breakable: false,
  stack(
    spacing: .3em,
    block(
      width: 100%, fill: P.band, stroke: P.band-stroke,
      inset: (x: .42em, y: .26em),
      grid(
        columns: (auto, 1fr, auto),
        align: (left + horizon, left + horizon, right + horizon),
        column-gutter: .55em,
        text(size: .86em, weight: "bold", fill: P.band-text, font: (hei,))[#let key = if code == none { "S" + str(n) } else { code }
          #mark(key, title)#key],
        text(size: .94em, weight: "bold", fill: P.band-text, font: (hei, cjk), lang: "zh")[#title],
        text(size: 8pt, fill: P.zh, font: (cjk,))[#src],
      ),
    ),
    if img != none { image(if theme-name == "mono" and mono != none { mono } else { img }, width: 100%) },
    if en != [] {
      set text(size: 1em, font: body-font, fill: P.ink, lang: "en")
      en
    },
    if zh != [] {
      set text(size: .86em, font: (cjk,), fill: P.zh, lang: "zh")
      zh
    },
    // qs 可以是单个 content，也可以是数组；两种都接
    if qs != () and qs != none {
      text(size: 8pt, fill: P.zh, font: (cjk,), weight: "bold")[可能考题]
      if type(qs) == array { points(..qs) } else { points(qs) }
    },
  ),
)

// ---------- 页面与分页 ----------
#let side(title, sub, a, b, c) = (title: title, sub: sub, columns: (a, b, c))
#let wide(title, sub, a, b) = (title: title, sub: sub, columns: (a, b))
#let full(title, sub, a) = (title: title, sub: sub, columns: (a,))
#let flow(title, sub, items, columns: 3) = (title: title, sub: sub, items: items, n: columns)
#let slides(title, sub, cards) = (title: title, sub: sub, items: cards, n: 2, single: true)
// One array per volume, one continuous physical page sequence.
#let series(..volumes) = {
  let parts = ()
  let books = volumes.pos()
  for (i, book) in books.enumerate() {
    assert(type(book) == array and book.len() > 0, message: "每册需要一个非空页面数组")
    for part in book {
      parts.push((: ..part, title: [#(i+1)/#books.len() · #part.title]))
    }
  }
  parts
}
#let width-for(n) = (page-w - m-left - m-right - (n - 1) * gutter) / n
#let styled(body, size, w) = {
  set text(size: size, font: body-font, fill: P.ink)
  set par(leading: lead, spacing: .65em, justify: false)
  show strong: set text(fill: P.accent, weight: "bold")
  block(width: w, breakable: false, body)
}
#let pack(part, minimum) = {
  if "columns" in part { return (part,) }
  let n = part.n
  assert(n in (1, 2, 3) and part.items.len() > 0, message: "分页需要 1–3 栏和至少一个内容块")
  let cols = ()
  let batch = ()
  let joined(items) = stack(spacing: .72em, ..items)
  for item in part.items {
    if part.at("single", default: false) { cols.push(item); continue }
    let trial = batch + (item,)
    if batch.len() > 0 and measure(styled(joined(trial), minimum, width-for(n))).height > col-h {
      cols.push(joined(batch))
      batch = ()
    }
    batch.push(item)
  }
  if batch.len() > 0 { cols.push(joined(batch)) }
  range(0, cols.len(), step: n).map(i => {
    let row = cols.slice(i, calc.min(cols.len(), i + n))
    (title: part.title, sub: part.sub, columns: row + ([],) * (n - row.len()))
  })
}

// ---------- 目录与跨页引用 ----------
#let spot(anchor) = {
  let loc = anchor.location()
  let col = query(selector(<ob-column>).before(loc)).last().value
  let names = ((), ("全",), ("左", "右"), ("左", "中", "右"))
  (page: loc.page(), slot: names.at(col.count).at(col.slot - 1), column: col.column)
}
#let jump(code) = context {
  let target = query(<ob-item>).find(x => x.value.code == code)
  assert(target != none, message: "找不到索引目标 " + code)
  if target != none { link(target.location(), text(fill: P.accent, weight: "bold")[#code]) }
}
#let directory(title, anchors, rows) = {
  assert(type(rows) == int and rows > 0, message: "目录每栏条数须为正整数")
  let line-for(x) = {
    let pos = spot(x)
    block(width: 100%, inset: (y: .42em), stroke: (bottom: .35pt + P.edge),
      link(x.location(), grid(columns: (3.8em, 1fr, auto), column-gutter: .35em,
        text(font: (hei, cjk), weight: "bold", fill: P.title)[#x.value.code],
        x.value.title, text(fill: P.title)[#pos.page · #pos.slot])))
  }
  let pages = ()
  for start in range(0, anchors.len(), step: 3 * rows) {
    let part = anchors.slice(start, calc.min(start + 3 * rows, anchors.len()))
    let k = calc.ceil(part.len() / 3)
    let cols = range(3).map(i => {
      let items = part.slice(calc.min(i*k, part.len()), calc.min((i+1)*k, part.len()))
      if items.len() == 0 { [] } else {
        stack(spacing: 0pt,
          block(width: 100%, inset: .4em, fill: P.band, stroke: P.band-stroke,
            text(font: (hei, cjk), fill: P.title, weight: "bold")[#items.first().value.code – #items.last().value.code #h(1fr) 页 · 栏]),
          ..items.map(line-for))
      }
    })
    pages.push(side(title, [按正文顺序 · 点击条目跳转 · 纸质版按页栏定位], ..cols))
  }
  pages
}

#let fit(body, page-num, slot, count, number, minimum, maximum) = context {
  let w = width-for(count)
  let height(size) = measure(styled(body, size, w)).height
  let low = minimum
  let high = maximum
  assert(height(low) <= col-h, message: "第 " + str(page-num) + " 页第 " + str(slot) + " 栏在 " + repr(low) + " 仍超高，请拆分内容块或换宽栏。")
  if height(high) <= col-h { low = high } else {
    for _ in range(12) {
      let mid = (low + high) / 2
      if height(mid) > col-h { high = mid } else { low = mid }
    }
  }
  let fill = calc.round(100 * height(low) / col-h, digits: 1)
  let metric = (schema: 2, theme: theme-name, page: page-num, slot: slot, count: count,
    column: number, size: low, fill: fill, density: if fill == 0 { "empty" } else if fill < 65 { "sparse" } else if fill >= 98 { "tight" } else { "normal" })
  [#metadata(metric)<ob-column>]
  // Check only the selected size. Trial sizes can legitimately be too large.
  let check-math(it, limit) = {
    let natural = measure(it)
    if natural.width > limit + 0.01pt {
      // Inline expressions can wrap at operators. Fractions and matrices may not.
      if it.block or measure(it, width: limit).height <= natural.height + 0.01pt {
        panic("第 " + str(page-num) + " 页第 " + str(slot) + " 栏公式过宽 (" + repr(natural.width)
          + " > " + repr(limit) + ")，请分行、分组或改用 wide / full。")
      }
    }
    it
  }
  show math.equation.where(block: true): it => layout(area => check-math(it, area.width))
  show math.equation.where(block: false): it => context check-math(it, w)
  styled(body, low, w)
}

#let sheet(minimum: 9.5pt, maximum: 10.5pt, toc: none, rows: 20, duplex: false, ..sides) = {
  assert(sides.pos().len() > 0, message: "至少需要一页或一组内容")
  assert(minimum >= 8pt and minimum <= maximum, message: "字号区间无效，最低 8pt，建议 9.5pt")
  let margins = if duplex { (inside: m-left, outside: m-right) } else { (left: m-left, right: m-right) }
  set page(paper: "a4", flipped: true, binding: left, margin: (..margins, top: m-top, bottom: m-bottom))
  set text(font: body-font, fill: P.ink, lang: "zh")
  set par(leading: lead, justify: false, spacing: 0pt)
  context {
    let anchors = query(<ob-item>)
    let seen = (:)
    for x in anchors {
      let code = x.value.code
      assert(code not in seen, message: "重复索引代码 " + code)
      seen.insert(code, true)
    }
    let pages = ()
    for part in sides.pos() { pages += pack(part, minimum) }
    let indexed = if toc == none { pages.len() > 12 and anchors.len() > 0 } else { toc != false }
    if indexed {
      let title = if toc == none or toc == true { [考场索引] } else { toc }
      pages = directory(title, anchors, rows) + pages
    }
    let number = 0
    for (i, item) in pages.enumerate() {
      if i > 0 { pagebreak() }
      let banner = [
        #set text(font: (hei, cjk), size: 10pt, fill: P.title, weight: "bold")
        #item.title #h(.55em) #text(size: 8.5pt, fill: P.zh, weight: "regular")[#item.sub]
        #h(1fr) #text(size: 9pt)[#(i+1) / #pages.len()]
      ]
      assert(measure(block(width: width-for(1), banner)).height <= 14pt, message: "页眉太挤，请缩短标题或副标题")
      let n = item.columns.len()
      let cols = item.columns.enumerate().map(((j, body)) => fit(body, i+1, j+1, n, number+j+1, minimum, maximum))
      stack(spacing: 0pt,
        block(width: 100%, height: 15pt, banner),
        line(length: 100%, stroke: P.rule), v(10pt),
        grid(columns: (width-for(n),) * n, column-gutter: gutter, ..cols))
      number += n
    }
    [#metadata((pages: pages.len(), actual: counter(page).final().first(), columns: number, indexed: indexed, fonts: (latin, cjk, hei)))<ob-book>]
  }
}
