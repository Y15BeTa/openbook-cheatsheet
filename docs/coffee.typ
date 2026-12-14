// From the repository root: typst compile --root . --input theme=color docs/coffee.typ coffee.pdf
// Use theme=mono for the print edition. The questions and data are fictional.
#import "../skills/openbook-3col-aqua/assets/sheet.typ": *

#let waits = (4, 2, 18, 3, 3)
#let strip(values, chosen: ()) = grid(
  columns: (1fr,) * values.len(), gutter: 3pt,
  ..values.enumerate().map(((i, n)) => {
    let focus = i in chosen
    block(width: 100%, inset: (y: .27em),
      fill: if focus { P.title } else { none },
      stroke: .65pt + if focus { P.title } else { P.edge },
      align(center, text(size: 1em, weight: "bold", fill: if focus { white } else { P.ink }, str(n))))
  })
)
#let bar(label, value) = grid(columns: (4em, 1fr, 3em), column-gutter: .4em, align: horizon,
  text(size: .9em, label), rect(width: value / 6 * 100%, height: .7em, fill: P.title),
  text(size: .86em, weight: "bold")[#value min])
#let ask(body) = entry(hint: [题干], en: body)
#let solve(body) = answer(numbered: false, body)
#let column(..items) = stack(spacing: .6em, ..items.pos())

#let basics = column(
  topic("Q1", [平均要等多久？], src: [Mean])[
    #ask[Five customers recorded their waits in minutes. Find the mean waiting time.]
    #strip(waits)
    $ (4 + 2 + 18 + 3 + 3) / 5 = 30 / 5 = 6 $
    #solve[The five customers waited a total of 30 minutes. The mean waiting time was *6 minutes per customer*.]
    #points([按人数算。两位顾客都等了 3 分钟，要计入两次。])
  ],
  topic("Q2", [中间那个人等了多久？], src: [Median])[
    #ask[Find the median wait. Show how you chose the middle observation.]
    #strip(waits.sorted(), chosen: (2,))
    #solve[After sorting the five waits, the middle observation is the third one. The median was *3 minutes*.]
    #points([原始顺序的第三个数是 18，先排序才能取中位数。偶数个数据见 #jump("Q9")。])
  ],
  topic("Q3", [最常见的等待时间是多少？], src: [Mode])[
    #ask[Identify the mode. Did a majority of customers wait that long?]
    #entry(hint: [频数], en: [2 min × 1　 3 min × 2　 4 min × 1　 18 min × 1])
    #solve[The mode was *3 minutes*. It occurred twice, more often than any other wait. Only 2 of 5 customers (40%) waited that long, so it was *not a majority*.]
    #points([most frequent 指出现次数最多，majority 要超过一半。])
  ],
  topic("Q4", [最快和最慢相差多久？], src: [Range])[
    #ask[Calculate the range and interpret it in context.]
    $ R = max(t) - min(t) = 18 - 2 = 16 $
    #solve[The longest wait exceeded the shortest by *16 minutes*. The range alone cannot tell us how long the other three customers waited.]
    #points([问 range 时写差值和单位。若问区间，则写 from 2 to 18 minutes。])
  ],
  topic("Q5", [向赶课的同学报哪个数？], src: [Justify])[
    #ask[Which measure best describes a *typical* wait? Justify your choice using the data.]
    #bar([Mean], 6)
    #bar([Median], 3)
    #solve[I would report the *median of 3 minutes*. Four of the five waits were between 2 and 4 minutes. The single 18-minute wait pulled the mean up to 6 minutes.]
    #points([用 #jump("Q1") 和 #jump("Q2") 的结果解释选择，再指出哪条记录影响了均值。])
  ],
  topic("Q6", [平均偏离均值多少分钟？], src: [Mean absolute deviation])[
    #ask[Find the mean absolute deviation from the mean.]
    #entry(hint: [距均值], en: [4 → 2　 2 → 4　 18 → 12　 3 → 3　 3 → 3])
    $ (2 + 4 + 12 + 3 + 3) / 5 = 4.8 $
    #solve[On average, the waits differed from the 6-minute mean by *4.8 minutes*. The 18-minute wait alone accounts for half of the total absolute deviation.]
    #points([按 #jump("Q1") 的原顺序计算。先取绝对值，避免正负偏差相互抵消。])
  ],
)

#let changes = column(
  topic("Q7", [把 18 分钟改成 8 分钟呢？], src: [Correction])[
    #ask[Suppose 18 was a typo for 8. How would this correction affect the mean and median?]
    #strip((2, 3, 3, 4, 8), chosen: (4,))
    $ (30 - 18 + 8) / 5 = 4 $
    #solve[The mean falls by 2 minutes to *4 minutes*. The median stays at *3 minutes* because the middle observation is unchanged.]
    #points([更正一条记录，人数不变。删除记录时分母也要变，见 #jump("Q8")。])
  ],
  topic("Q8", [能直接删掉最长的一次吗？], src: [Exclusion])[
    #ask[Recalculate the mean without the 18-minute wait. Is its size alone a reason to drop it?]
    $ (30 - 18) / (5 - 1) = 12 / 4 = 3 $
    #solve[Excluding that wait gives a mean of *3 minutes*. If the wait was real, dropping it would understate the average delay experienced by the five customers.]
    #points([先查记录是否有误。真实的长等待也属于顾客体验。])
  ],
  topic("Q9", [第六位顾客等了 6 分钟], src: [New observation])[
    #ask[Add a sixth wait of 6 minutes to the original five. Which measure changes?]
    #strip((2, 3, 3, 4, 6, 18), chosen: (2, 3))
    #solve[The mean stays at *6 minutes* because the new value equals the old mean. The median rises to *(3 + 4) / 2 = 3.5 minutes*.]
    #points([偶数个数据取中间两个数的平均值。注意新数据插入的位置。])
  ],
  topic("Q10", [想把均值降到 5 分钟], src: [Work backwards])[
    #ask[How long would a sixth customer have to wait for the new mean to be exactly 5 minutes?]
    $ (30 + x) / 6 = 5 quad arrow.r quad x = 6 times 5 - 30 = 0 $
    #solve[The sixth customer would need *immediate service*. Any positive wait would leave the mean above 5 minutes.]
    #points([用目标均值乘新人数，再减去原来的总等待时间。])
  ],
  topic("Q11", [上午和下午的均值怎么合并？], src: [Weighted mean])[
    #ask[The original five visited in the morning. Another 15 customers averaged 2 minutes in the afternoon. Find the overall mean.]
    $ (5 times 6 + 15 times 2) / (5 + 15) = 60 / 20 = 3 $
    #solve[The overall mean was *3 minutes*. The afternoon group had three times as many customers, so its mean carries three times the weight.]
    #points([直接算 (6 + 2) / 2 会得到 4，等于给两批顾客相同权重。])
  ],
  topic("Q12", [全天有多少人按时取杯？], src: [Combined rate])[
    #ask[In #jump("Q11"), 12 afternoon customers waited at most 4 minutes. What was the daily success rate?]
    #solve[Four qualified in the morning (#jump("Q13")) and 12 in the afternoon. In total, *16 out of 20 customers (80%)* got their coffee on time.]
    #points([均值不能直接推出达标率，需知道每批实际达标的人数。])
  ],
)
#let compare = column(
  topic("Q13", [最多等 4 分钟的占比], src: [At most])[
    #ask[What percentage of customers waited *at most* 4 minutes?]
    #strip(waits.sorted(), chosen: (0, 1, 2, 3))
    $ t <= 4 quad arrow.r quad 4 / 5 times 100% = 80% $
    #solve[Four of the five customers waited 4 minutes or less. The observed proportion was *80%*.]
    #points([at most 和 no more than 都含等号。深色格表示计入的人。])
  ],
  topic("Q14", [少于 4 分钟的占比], src: [Less than])[
    #ask[What percentage waited *less than* 4 minutes? How much lower is this than the result in #jump("Q13")?]
    #strip(waits.sorted(), chosen: (0, 1, 2))
    $ t < 4 quad arrow.r quad 3 / 5 times 100% = 60% $
    #solve[The customer who waited exactly 4 minutes no longer counts. The proportion falls from 80% to *60%*, a drop of *20 percentage points*.]
    #points([百分点看差值。若问相对降幅，算 (80 − 60) / 80 = 25%。])
  ],
  topic("Q15", [至少 4 分钟和超过 4 分钟], src: [At least vs. more than])[
    #ask[Compare the proportions who waited *at least* 4 minutes and *more than* 4 minutes.]
    #entry(hint: [至少], en: [$t >= 4$　4 and 18 minutes　$2/5 = 40%$])
    #entry(hint: [超过], en: [$t > 4$　18 minutes only　$1/5 = 20%$])
    #solve[Exactly *40%* waited at least four minutes, but only *20%* waited longer than four minutes.]
    #points([用补集检查。至少对应 #jump("Q14") 的反面，超过对应 #jump("Q13") 的反面。])
  ],
  topic("Q16", [随机抽两人，都能按时取杯吗？], src: [Without replacement])[
    #ask[Pick two different customers uniformly at random. What is the probability that both waited at most 4 minutes?]
    $ P("both") = 4 / 5 times 3 / 4 = 3 / 5 = 60% $
    #solve[Four customers qualified. Given that the first qualified, three of the remaining four qualify. The probability that both qualify is *60%*.]
    #points([不放回抽样，第二次的分子和分母都减一。])
  ],
  topic("Q17", [能承诺八成顾客 4 分钟内取杯吗？], src: [Evaluate])[
    #ask[Can the café claim that at least 80% of all customers will receive their coffee within 4 minutes?]
    #solve[*No.* The 80% figure in #jump("Q13") describes only these five visits. A small sample from one morning may miss busier periods. I would sample more visits across days and time slots before making that claim.]
    #points([先限定样本，再指出偏差，最后给出改进抽样的方法。])
  ],
  topic("Q18", [按时取杯的人中，多少人等了 3 分钟？], src: [Given that])[
    #ask[Choose one of the five customers at random. Given a wait of at most 4 minutes, how likely is a wait of exactly 3 minutes?]
    #solve[Of the four customers who met the limit, two waited exactly 3 minutes. The conditional probability is *2/4 = 50%*.]
    #points([given that 先缩小范围。若从全部五人中选，结果为 #jump("Q3") 的 40%。])
  ],
)
#sheet(side([校园咖啡店 · 买杯咖啡要等多久？], [同一早晨的等待时间 4、2、18、3、3 分钟 · 除题目另有说明外，均使用原数据 · 自拟练习], basics, changes, compare), minimum: 8pt, maximum: 8.2pt)
