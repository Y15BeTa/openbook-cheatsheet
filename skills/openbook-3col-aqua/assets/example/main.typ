// 示例：三栏与两栏合订。换成自己的课程内容时只改本文件。
// 内容为虚构示例，用于演示条目粒度，不代表任何真实课程考点。
#import "sheet.typ": sheet, series, slides, side, jump, slidecard, topic, entry, answer, points, fig, vocab, letter

#let front = side(
  [CM 虚构示例 · 知识点汇编],
  [示例 · 中文线索复位 · 英文短句作答],
  [
    #topic("A1", [需求校核三步], src: [讲义 p.12–14])[
      #entry(
        hint: [先判动词],
        en: [Check whether each requirement states a single verifiable action.],
        zh: [一条需求只做一件事；出现 and/or 立刻拆开。],
      )
      #entry(
        hint: [再判主体],
        en: [Identify who performs the action and who holds the decision authority.],
        zh: [动作主体与决定权归属常被写混。],
      )
      #entry(
        hint: [最后判判据],
        en: [Confirm that a measurable fit criterion accompanies every requirement.],
        zh: [没有可测判据的需求，视为未写完。],
        flag: true,
      )
    ]
    #topic("A2", [曲解类错误], src: [案例 1])[
      #entry(
        hint: [症状],
        en: [The requirement transfers final authority to an automated component.],
        zh: [把"最终决定"写成"自动批准"，即曲解。],
      )
      #entry(
        hint: [改法],
        en: [Route the case to the officer, then let the officer decide.],
        zh: [补回路由与决定两步，只补路由不算改对。],
      )
    ]
    #topic("A3", [验收判据])[
      #entry(
        hint: [写法],
        en: [State the threshold, the unit and the condition that fails the test.],
        zh: [判据三件套：阈值、单位、失败条件。],
        flag: true,
      )
      #entry(
        hint: [检查],
        en: [Apply the criterion to one concrete case and record the result.],
        zh: [拿一个具体数字代进去，缺任一项即判失败。],
        src: [讲义 p.17],
      )
    ]
  ],
  [
    #topic("B1", [架构 tactics], src: [讲义 p.31–33])[
      #entry(
        hint: [识别],
        en: [Name the quality attribute first, then the tactic that addresses it.],
        zh: [先点名质量属性，再点招法，顺序反了会失分。],
      )
      #entry(
        hint: [画图],
        en: [Draw the boundary, the component and the direction of control.],
        zh: [箭头表示控制流，不是数据流。例题 #jump("Q-02") · 词表 #jump("B")],
        flag: true,
      )
      #entry(
        hint: [解释],
        en: [The tactic isolates the fault so that the failure does not propagate.],
        zh: [一句话说清隔离了什么、挡住了什么。],
      )
    ]
    #topic("B2", [评价与评分], src: [讲义 p.35])[
      #entry(
        hint: [骨架],
        en: [The design supports quality X because tactic Y isolates Z.],
        zh: [评价句固定三段：主张—依据—隔离对象。],
      )
      #entry(
        hint: [代价],
        en: [The added indirection raises latency and operating cost.],
        zh: [比较题必须给代价，只写优点扣分。],
      )
    ]
    #topic("B3", [责任映射], src: [讲义 p.38])[
      #entry(
        hint: [对应],
        en: [Map each non-functional requirement to the component that owns it.],
        zh: [一个需求只挂一个责任组件，重复挂会失分。],
      )
    ]
  ],
  [
    #topic("G1", [英文句式])[
      #entry(
        hint: [判不符合],
        en: [This does not satisfy the criterion because it does not specify a threshold.],
        zh: [先说不满足，再给缺的是什么。],
      )
      #entry(
        hint: [给修正],
        en: [It should be rewritten to state the threshold and the responsible role.],
        zh: [修正句要给两个成分，别只给一个。],
      )
      #entry(
        hint: [收尾],
        en: [Therefore the requirement is incomplete, not incorrect.],
        zh: [区分 incomplete 与 incorrect，结论词要选准。],
        src: [评分标准],
      )
      #entry(
        hint: [举例],
        en: [For example, a claim above the threshold must reach the officer first.],
        zh: [举例要带具体条件，不写"例如某些情况"。],
      )
    ]
    #topic("G2", [常用动词])[
      #entry(
        hint: [justify],
        en: [Justify the choice with one criterion and one consequence.],
        zh: [给理由，不能只写结论。],
      )
      #entry(
        hint: [identify],
        en: [Identify the component and state what it owns.],
        zh: [identify 常要两个成分：对象＋职责。],
      )
    ]
    #topic("Z1", [来源与边界])[
      #entry(
        hint: [来源],
        en: [Page numbers refer to the lecture slides of this version.],
        zh: [页码只对本版讲义有效，换版要重核。],
      )
      #entry(
        hint: [边界],
        en: [This sheet covers published task types, not unknown variations.],
        zh: [不保证未知题型变式，也不等于已掌握。],
      )
    ]
  ],
)

#let back = side(
  [CM 虚构示例 · 习题卡],
  [题干 → 英文答案 → 中文解析 → 自检项],
  [
    #topic("Q-01", [案例·找缺失], src: [自拟 Quiz Q1])[
      #entry(
        hint: [题干],
        en: [The team works without fixed iterations, forecasts without estimates, and keeps debt off the backlog. It neither asks stakeholders for feedback nor reviews its own process. Identify five changes and explain how each helps.],
        zh: [找出 5 处缺失，并说明每处补上后为什么能改善。],
      )
      #answer(
        [Introduce sprints and a sprint backlog so the team has a shared short-term goal.],
        [Estimate backlog items before planning, and track velocity so forecasts improve over time.],
        [Track technical debt in the backlog so future repair cost stays visible to the team.],
        [Hold a sprint review with the stakeholder so feedback reaches the next planning.],
        [Run a retrospective each sprint so process problems are fixed rather than repeated.],
      )
      #points(
        [自检：五项与题干一一对应],
        [每项挂到案例里的具体缺口],
        [不写成通用 Scrum 教条],
      )
    ]
  ],
  [
    #topic("Q-02", [架构边界题], src: [讲义 p.31])[
      #entry(
        hint: [题干],
        en: [Draw the trust boundary and state the role of each component.],
        zh: [画边界、点组件、写职责。回看原理 #jump("B1")。],
      )
      #answer(numbered: false)[Keep the client outside the trust boundary. It sends requests to the gateway and the policy service. Inside the boundary, the gateway routes requests, the policy service checks permissions, and the ledger records the result.]
      #fig(read("figures/arch.svg", encoding: none), caption: [自绘示意图 · 虚线框内为可信区])
      #entry(
        hint: [判分],
        en: [Arrows show control flow, not data flow.],
        zh: [箭头方向写反要扣分。],
        flag: true,
      )
    ]
  ],
  [
    #topic("Z2", [怎么用这本册子])[
      #entry(
        hint: [顺序],
        en: [Find the task type in the index, then read the answer block only.],
        zh: [先按题型查目录，只读 Answer 段就能作答。],
      )
      #entry(
        hint: [别读错],
        en: [The Chinese line is a pointer, not the answer. Write the English one.],
        zh: [中文只是索引，卷面写英文段。],
      )
      #points(
        [题号只在卡头出现一次],
        [编号＝题目要数的那几项],
        [图按正文字号截图],
      )
    ]
  ],
)

#let words = side(
  [CM 虚构示例 · 单词表],
  [A–Z · 题干词优先 · 每条带来源页码],
  [
    #letter("A", note: [7 条])
    #vocab([account for], [解释原因；占…比例], pos: [v.], src: [题 p.3])
    #vocab([appropriate], [合适的，切合的], pos: [adj.], src: [题 p.1])
    #vocab([approximately], [近似地，大致], pos: [adv.], src: [题 p.7])
    #vocab([assume], [假设（后接条件）], pos: [v.], src: [讲义 p.9], flag: true)
    #vocab([attribute], [属性；归因于], pos: [n./v.], src: [讲义 p.4])
    #vocab([authentication], [身份认证], pos: [n.], src: [讲义 p.31])
    #vocab([authorization], [授权，权限判定], pos: [n.], src: [讲义 p.32], flag: true)
    #letter("B")
    #vocab([baseline], [基线，比较基准], pos: [n.], src: [讲义 p.18])
    #vocab([bound], [界限，上下限], pos: [n.], src: [题 p.5])
    #vocab([boundary], [边界 · 原理 #jump("B1") · 例题 #jump("Q-02")], pos: [n.], src: [讲义 p.31])
    #letter("C")
    #vocab([concurrent], [并发的], pos: [adj.], src: [题 p.4])
    #vocab([constraint], [约束，限制条件], pos: [n.], src: [讲义 p.20])
    #vocab([criterion], [判据，准则], pos: [n.], src: [讲义 p.14])
  ],
  [
    #letter("D")
    #vocab([determine], [求出，确定（常要算数）], pos: [v.], src: [题 p.2])
    #vocab([distinguish], [区分（两个易混概念）], pos: [v.], src: [题 p.6])
    #letter("E")
    #vocab([elicit], [引出（需求）], pos: [v.], src: [讲义 p.8])
    #vocab([evidence], [证据，依据], pos: [n.], src: [讲义 p.11])
    #vocab([exceed], [超过，超出], pos: [v.], src: [讲义 p.7], flag: true)
    #vocab([exempt], [豁免的], pos: [adj.], src: [讲义 p.7])
    #letter("I")
    #vocab([identify], [指出，识别（对象＋职责）], pos: [v.], src: [题 p.2])
    #vocab([illustrate], [举例或画图说明], pos: [v.], src: [题 p.8])
    #vocab([incomplete], [不完整（≠ incorrect）], pos: [adj.], src: [评分标准], flag: true)
  ],
  [
    #letter("J")
    #vocab([justify], [给出理由，不能只写结论], pos: [v.], src: [题 p.1])
    #letter("M")
    #vocab([measurable], [可度量的（指标＋阈值＋条件）], pos: [adj.], src: [讲义 p.14])
    #vocab([misinterpretation], [曲解，理解错误], pos: [n.], src: [案例 1])
    #letter("R")
    #vocab([respectively], [分别地（顺序一一对应）], pos: [adv.], src: [题 p.1])
    #vocab([route], [路由，转交], pos: [v./n.], src: [案例 1])
    #letter("V")
    #vocab([verify], [验证（给出证据）], pos: [v.], src: [题 p.5])
    #letter("W")
    #vocab([whereas], [然而（对比两句）], pos: [conj.], src: [题 p.9])
  ],
)

#let lecture = slides(
  [CM 虚构示例 · PPT 逐页精读],
  [每栏一张 · 截图 → 中英解析 → 可能考题], (
  [
    #slidecard(12, [边界与职责], src: [L03 p.12], img: read("figures/arch.svg", encoding: none),
      en: [The boundary separates the trusted core from the untrusted edge.],
      zh: [边界把可信核心与不可信边缘分开；箭头表示控制流，不是数据流。],
      qs: ([画出边界并标注每个组件的职责], [说明 Policy 与 Ledger 之间的箭头表示什么]))
  ],
  [
    #slidecard(14, [失败路径], src: [L03 p.14],
      en: [If the policy check fails, reject the request and record the denial in a separate audit log. Do not call the ledger.],
      zh: [策略检查失败时请求被拒并记录，不进台账。],
      qs: ([补一句失败路径], [说明日志在这里的作用]))
  ],
))

#let tools = side([CM 虚构示例 · 公式、画图与案例], [示意数据 · 自拟练习],
  [#topic("F1", [公式 · 平均响应时间])[
    #entry(hint: [单位], en: [For $n > 0$ requests with latencies $t_i$ in ms, the arithmetic mean is $bar(t) = sum_(i=1)^n t_i / n$.])
    #answer(numbered: false)[For 20, 30 and 70 ms, the mean is $(20+30+70)/3 = 40$ ms. The mean alone does not bound the maximum.]
  ]],
  [#topic("D1", [画图 · 调用关系])[
    #fig(read("figures/arch.svg", encoding: none), caption: [自绘 · 箭头从调用方指向被调用方])
    #answer([Draw the four components.], [Connect the client to both services.], [Draw an arrow from each service to the ledger.])
  ]],
  [#topic("C1", [案例 · 误读平均值])[
    #entry(hint: [反例], en: [A team reports a mean of 40 ms and claims that every request took less than 60 ms.])
    #answer(numbered: false)[The claim is false. The 70 ms request violates the bound even though the mean is below 60 ms.]
    #points([区分平均值与逐条上限], [给出超限样本，见 #jump("F1")])
  ]],
)
#sheet(..series((front,), (back,), (words,), (tools,), (lecture,)), toc: [CM · 考场索引])
