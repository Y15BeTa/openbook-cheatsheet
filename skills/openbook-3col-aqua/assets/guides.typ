// Copy this file next to sheet.typ as main.typ. Keep any subset of the four pages below.
#import "sheet.typ": *
#let source = [自拟题 · 自拟解答]
#let base = [自拟数据 · 100 封邮件中有 30 封垃圾邮件 · 正类为垃圾邮件]
#let ref = link("https://developers.google.com/machine-learning/crash-course/classification/accuracy-precision-recall")[W01 · Google ML Crash Course · 2026-12-15 查阅]
#let tab(n, ..cells) = block(width: 100%, above: .45em, below: .5em, {
  set text(size: .92em)
  table(columns: (1fr,) * n, align: center + horizon, inset: (x: 2pt, y: 4pt),
    stroke: (y: .4pt + P.edge, x: none), fill: (x, y) => if y == 0 {P.band} else {none}, ..cells.pos())
})
#let counts = tab(5, [模型], [TP], [FP], [FN], [TN], [A], [20], [5], [10], [65], [B], [27], [18], [3], [52])
#let note(body) = block(width: 100%, inset: .6em, stroke: .55pt + P.edge, text(size: .9em, fill: P.ink,body))
#let english = side([英文答题示例 · 邮件分类], base,
 [
  #topic("E1", [Define · 给出定义], src: source)[
   #counts
   #entry(hint:[题干], en:[Define precision and interpret it for model A.])
   #answer(numbered:false)[Precision is the fraction of flagged messages that are actually spam. Model A flags 25 messages, of which 20 are spam. Its precision is therefore 80%.]
   #points([定义先说分母，再说明其中哪一部分符合条件。],[指标定义见 W01，表中数字为自拟。])
  ]
  #topic("E2", [Explain · 解释原因], src: source)[
   #entry(hint:[题干], en:[Why can high accuracy hide poor spam detection?])
   #answer(numbered:false)[If most messages are legitimate, correct decisions on that majority can dominate accuracy. A filter that accepts every message gets 70 out of 100 decisions right here, yet misses all 30 spam messages.]
   #entry(hint:[因果句], en:[Because …, the overall score can remain high even when …])
  ]
  #topic("E3", [改写模糊结论], src: [自拟改写])[
   #entry(hint:[原句], en:[The model works well.])
   #answer(numbered:false)[On this sample, A catches 20 of the 30 spam messages and incorrectly flags 5 legitimate messages.]
   #note[#ref \ Accuracy, recall, precision, and related metrics]
  ]
  #topic("E3b",[反例怎么写],src:[自拟题 · 自拟解答])[
   #entry(hint:[追问],en:[Give a counterexample to “All flagged messages are spam.”])
   #answer(numbered:false)[A flags five legitimate messages. Any one of these five is a counterexample, so the statement is false.]
   #points([全称命题只需一个反例。])
  ]
 ],[
  #topic("E4", [Compare · 同一尺度比较], src: source)[
   #entry(hint:[题干], en:[Compare A and B in terms of precision and recall.])
   #tab(3,[Model],[Precision],[Recall],[A],[80%],[66.7%],[B],[60%],[90%])
   #answer(numbered:false)[A has higher precision than B (80% versus 60%), whereas B has higher recall (90% versus 66.7%). B catches seven more spam messages but flags thirteen more legitimate messages.]
   #points([按同一指标成对比较，写清方向与差值。])
  ]
  #topic("E5", [Justify · 给出选择依据], src: source)[
   #entry(hint:[题干], en:[Choose a filter if at most ten legitimate messages may be flagged per 100 emails in this sample.])
   #answer(numbered:false)[I would choose A. Its five false positives meet the limit of ten. B exceeds the limit by eight, despite its higher recall.]
   #entry(hint:[依据句], en:[I would choose … because it meets the limit of …])
  ]
  #topic("E6", [限定词改变结论], src: [自拟对照])[
   #entry(hint:[at most 5], en:[A qualifies because five is within the limit.])
   #entry(hint:[严格小于], en:[With fewer than five allowed, A fails.])
   #points([限定词决定是否包含边界，保留题干原词。])
  ]
  #topic("E6b",[Recommend · 条件反转],src:[自拟题 · 自拟解答])[
   #entry(hint:[追问],en:[Which filter should a team use if it can tolerate at most five missed spam messages?])
   #answer(numbered:false)[B misses three messages and meets the target. A misses ten. I would choose B under this constraint.]
   #points([先确认约束是误报还是漏报。])
  ]
 ],[
  #topic("E7", [Calculate · 写出过程], src: source)[
   #entry(hint:[题干], en:[Calculate the change in recall when switching from A to B.])
   #answer([A detects 20 out of 30 spam messages, so its recall is about 66.7%.], [B detects 27 out of 30, giving 90% recall.], [The increase is $7/30$, or about 23.3 percentage points.])
   #points([比例差写 percentage points。相对增幅为 7/20，即 35%。])
  ]
  #topic("E8", [Evaluate · 说明局限], src: source)[
   #entry(hint:[题干], en:[Does this sample establish that B will always detect more spam?])
   #answer(numbered:false)[No. B detects more spam on these 100 messages. The sample may omit new campaigns or languages, so I would compare both models on a later, independently labelled batch.]
   #entry(hint:[限定句], en:[The evidence supports … on this sample. To test whether it generalizes, I would …])
  ]
  #topic("E9", [列出两条理由], src: source)[
   #entry(hint:[题干], en:[State two reasons to keep human review.])
   #answer([A reviewer can restore legitimate messages that were flagged in error.], [Reviewers can label new spam patterns for the next evaluation.])
   #points([两条理由分别落在纠错与评估上，避免同义重复。])
  ]
  #topic("E9b",[Distinguish · 区分两种错误],src:[自拟题 · 自拟解答])[
   #entry(hint:[追问],en:[Distinguish a false positive from a false negative in this setting.])
   #answer(numbered:false)[A false positive hides a legitimate email. A false negative lets spam through. The first can delay a reply, while the second adds noise to the inbox.]
   #points([各写一个定义与具体后果。])
  ]
 ])
#let formulas = side([公式表 · 二分类指标],base,
 [
  #topic("F1",[先选分母],src:[自拟数据])[
   #counts
   #entry(hint:[符号],en:[TP and TN count correct decisions. FP counts legitimate messages flagged as spam. FN counts missed spam.])
   #entry(hint:[总数],en:[$N = "TP"+"FP"+"FN"+"TN" = 100$])
   #points([各比例无量纲，分母为零时说明未定义。])
  ]
  #topic("F2",[Precision · 查准率],src:[W01 · 自拟演算])[
   #entry(hint:[已标记],en:[$P = "TP" / ("TP" + "FP")$])
   #answer(numbered:false)[A has precision $20/25 = 80%$. B has precision $27/45 = 60%$. A larger share of A’s flags are correct.]
   #points([预测为正的邮件放在分母，误报也要算入。])
  ]
  #topic("F3",[Recall · 召回率],src:[W01 · 自拟演算])[
   #entry(hint:[实际为正],en:[$R = "TP" / ("TP" + "FN")$])
   #answer(numbered:false)[A catches $20/30 approx 66.7%$ of spam. B catches $27/30 = 90%$. The denominator stays at 30 because both models see the same messages.]
   #note[#ref \ Accuracy, recall, precision, and related metrics]
  ]
  #topic("F3b",[边界情况 · 零分母],src:[自拟题 · 自拟解答])[
   #entry(hint:[追问],en:[A filter flags nothing. What are its precision and recall on these 100 messages?])
   #answer(numbered:false)[Precision is undefined because there are no flags. Recall is $0/30 = 0$. Accuracy is $70/100 = 70%$.]
   #points([零分母与分子为零的情况要分开判断。])
  ]
 ],[
  #topic("F4",[Accuracy · 总体正确率],src:[W01 · 自拟演算])[
   #entry(hint:[所有邮件],en:[$("TP"+"TN") / N$])
   #answer(numbered:false)[A gets $(20+65)/100=85%$ correct. B gets $(27+52)/100=79%$ correct. With equal error costs, A makes six fewer mistakes.]
   #points([全部判为正常邮件的基线为 70%。])
  ]
  #topic("F5",[False positive rate · 误报率],src:[W01])[
   #entry(hint:[实际为负],en:[$"FPR" = "FP" / ("FP" + "TN")$])
   #answer(numbered:false)[A flags $5/70 approx 7.1%$ of legitimate messages. B flags $18/70 approx 25.7%$.]
   #entry(hint:[易混],en:[For A, $5/25 = 20%$ is the share of false alerts among flags. It has a different denominator.])
  ]
  #topic("F6",[反向验算 · 补集],src:[据 F3、F5 推导])[
   #entry(hint:[漏报率],en:[$"FNR" = 1-R = "FN" / ("TP" + "FN")$])
   #entry(hint:[特异度],en:[$"TNR" = 1-"FPR"$])
   #tab(3,[Model],[FNR],[TNR],[A],[33.3%],[92.9%],[B],[10.0%],[74.3%])
   #points([同一实际类别中的两种结果之和为 100%。])
  ]
  #topic("F6b",[反推未知计数],src:[自拟题 · 自拟解答])[
   #entry(hint:[追问],en:[Given 30 spam messages, 90% recall and 60% precision, recover the counts.])
   #answer(numbered:false)[Recall gives $"TP" = 30 times 0.9 = 27$. There are $27/0.6=45$ flags. Hence FP = 18, FN = 3 and TN = 52.]
   #points([本题比例精确。若比例经四舍五入，计数可能不唯一。])
  ]
 ],[
  #topic("F7",[F1 · 查准率与召回率的调和平均],src:[W01])[
   #entry(hint:[计数式],en:[$F_1 = (2 "TP")/(2 "TP" + "FP" + "FN")$])
   #answer(numbered:false)[For A, $40/55 approx 72.7%$. For B, $54/75 = 72%$. Using raw counts avoids rounding intermediate values.]
   #points([只改变 TN 不会改变这个分数。])
  ]
  #topic("F8",[按代价选模型],src:[自拟损失函数])[
   #entry(hint:[题设],en:[Each false alarm costs 2 points. Each miss costs 5. Correct decisions cost zero.])
   #entry(hint:[总损失],en:[$L=2 "FP"+5 "FN"$])
   #tab(3,[Model],[Calculation],[Loss],[A],[$10+50$],[60],[B],[$36+15$],[51])
   #answer(numbered:false)[B saves nine penalty points on this batch.]
  ]
  #topic("F9",[求临界值],src:[据 F8 推导])[
   #entry(hint:[设未知数],en:[Keep the false alarm cost at 2 and let each miss cost $c$ points.])
   #answer(numbered:false)[B wins if $36 + 3c < 10 + 10c$. Thus $c > 26/7 approx 3.71$. The models tie at the exact boundary.]
   #points([优先使用精确分数判断是否取等号。])
  ]
  #topic("F9b",[总成本与平均成本],src:[自拟题 · 自拟解答])[
   #entry(hint:[追问],en:[The batch contains 100 messages. How much does B save per message?])
   #answer(numbered:false)[The loss per message falls from $60/100=0.60$ to $51/100=0.51$ points. This saves 0.09 points per message, a relative reduction of $9/60=15%$.]
   #points([算降低比例时，分母使用原模型的损失。])
  ]
 ])
#let drawings = side([画图方法 · 从计数到决策], [自拟数据 · 三幅图均为自绘 · 正类为垃圾邮件],
 [
  #topic("D1",[画混淆矩阵],src: [自拟 · 模型 A])[
   #entry(hint:[已知],en:[Among 100 emails, 30 are spam. A flags 25 emails, including 20 spam messages.])
   #answer([Label rows with actual classes and columns with predictions.],[Put the 20 correctly flagged messages in the upper left.],[Complete the margins before filling in the last three cells.])
  ]
  #topic("D2",[行看真实，列看预测],src:[自绘 · 据 D1])[
   #tab(4,[Actual],[Flag],[Pass],[Total],[Spam],[*TP 20*],[FN 10],[30],[Legit],[FP 5],[*TN 65*],[70],[Total],[25],[75],[100])
   #entry(hint:[右上],en:[Subtract true positives from all spam to get $30-20=10$ misses.])
   #entry(hint:[左下],en:[Of all flags, $25-20=5$ are false alarms.])
   #entry(hint:[右下],en:[The filter passes $70-5=65$ legitimate messages.])
  ]
  #topic("D3",[检查轴有没有画反],src:[自拟解答])[
   #answer(numbered:false)[Read across the spam row to find recall, $20/30$. Read down the flag column to find precision, $20/25$.]
   #note[对角线是正确判断。交换行列后，FP 与 FN 的位置也要交换。]
  ]
  #topic("D3b",[变式 · 补画模型 B],src:[自拟题 · 自拟解答])[
   #entry(hint:[追问],en:[B flags 45 emails, including 27 of the 30 spam messages. Fill in the missing cells.])
   #answer(numbered:false)[The spam row is 27 and 3. The legitimate row is 18 and 52. The pass column sums to 55.]
   #points([用各行总数和各列总数分别验算。])
  ]
 ],[
  #topic("D4",[画分类流程图],src:[自拟规则])[
   #entry(hint:[规则],en:[Flag a message when its score is at least 0.70. Otherwise, deliver it.])
   #answer([Write the decision as a yes/no question.],[Label both branches and give each branch a destination.])
  ]
  #topic("D5",[把等号画在正确的分支],src:[自绘 · 据 D4])[
   #align(center)[
    #box(inset: 5pt, stroke: .7pt + P.edge)[Input score $s$]
    #v(3pt)
    $arrow.b$
    #v(3pt)
    #box(inset: 6pt, fill:P.band, stroke: .9pt + P.title)[$s >= 0.70$ ?]
    #v(4pt)
    #grid(columns:(1fr,1fr), gutter:4pt, align:center,
      [$arrow.bl$ Yes], [No $arrow.br$],
      box(inset:5pt,stroke:.7pt + P.edge)[Flag for review],box(inset:5pt,stroke:.7pt + P.edge)[Deliver])
   ]
   #points([箭头表示处理顺序，两个出口互斥且覆盖全部有效分数。])
  ]
  #topic("D6",[挑三个数走一遍],src:[自拟验算])[
   #tab(3,[Score],[Branch],[Action],[0.69],[No],[Deliver],[0.70],[Yes],[Flag],[0.71],[Yes],[Flag])
   #answer(numbered:false)[The equality case follows the Yes branch. Replacing “at least” with “above” would send 0.70 to Deliver.]
  ]
  #topic("D6b",[变式 · 加入人工复核],src:[自拟题 · 自拟解答])[
   #entry(hint:[追问],en:[Send scores from 0.50 up to but excluding 0.70 to a reviewer.])
   #answer(numbered:false)[Add a second decision on the No branch. Review if $s >= 0.50$ and deliver otherwise. The Yes branch of the first decision is unchanged.]
   #points([检查 0.50 进复核、0.70 进标记。])
  ]
 ],[
  #topic("D7",[画树状图 · 错误代价],src:[自拟 · 模型 A])[
   #entry(hint:[题设],en:[Each false positive costs 2 points. Each missed spam message costs 5. Correct decisions cost zero.])
   #answer([Start with all 100 messages.],[Split by actual class, then by the filter decision.],[Label each leaf with its count and total cost.])
  ]
  #topic("D8",[分支和叶节点],src:[自绘 · 据 D1、D7])[
   #align(center)[
    #box(stroke:.8pt + P.title,inset:5pt,fill:P.band)[*100 messages*]
    #v(3pt)
    #grid(columns:(1fr,1fr),align:center,gutter:4pt,[$arrow.bl$ Spam 30], [Legit 70 $arrow.br$],
      [$arrow.bl$ Flag / Pass $arrow.br$],[$arrow.bl$ Flag / Pass $arrow.br$])
    #v(2pt)
    #tab(4,[TP],[FN],[FP],[TN],[20],[10],[5],[65],[0 pts],[50 pts],[10 pts],[0 pts])
   ]
   #points([末两行依次为邮件数、该分支累计损失。])
  ]
  #topic("D9",[从叶子往回验算],src:[自拟解答])[
   #entry(hint:[样本量],en:[$20+10+5+65=100$])
   #entry(hint:[总损失],en:[$10 times 5 + 5 times 2 = 60$ points.])
   #answer(numbered:false)[The average loss is $60/100=0.6$ points per email. Misses account for $50/60$ of the total loss.]
   #note[用数量做分支时先乘单位代价，求平均时再除以总数。]
  ]
  #topic("D9b",[变式 · 调整代价],src:[自拟题 · 自拟解答])[
   #entry(hint:[追问],en:[If a miss costs only one point, which labels in the drawing change?])
   #answer(numbered:false)[The FN leaf now costs 10 points. The total falls to 20 points. All branch counts and the other three leaf costs stay the same.]
   #points([改变代价只重算损失，不移动样本。])
  ]
 ])
#let cases = side([案例库 · 同一组数据，不同决策], base,
 [
  #topic("C1",[案例一 · 误报有硬上限],src:source)[
   #counts
   #entry(hint:[情境],en:[A support team cannot afford to hide urgent customer requests. It allows at most 8 false alarms per 100 messages in this batch.])
   #entry(hint:[问题],en:[Which model meets the constraint, and what does the team give up?])
  ]
  #topic("C2",[先筛掉不可行选项],src:[据 C1 计算])[
   #tab(3,[Model],[False alarms],[Margin to 8],[A],[5],[3 below],[B],[18],[10 above])
   #answer(numbered:false)[Only A satisfies the cap. B would catch seven more spam messages, but it would also flag thirteen more legitimate ones. I would use A for this batch and monitor the false alarm count.]
   #points([先判断是否符合硬约束，再说具体代价。])
  ]
  #topic("C3",[变式 · 分母改变],src:[自拟变式])[
   #entry(hint:[改题],en:[What if at most 5% of legitimate mail may be flagged?])
   #answer(numbered:false)[Neither model qualifies. Five percent of 70 is 3.5, so the largest permitted whole count is three. A already flags five.]
   #note[题干说「所有邮件」还是「正常邮件」会改变分母。]
  ]
  #topic("C3b",[变式 · 放宽限制],src:[自拟题 · 自拟解答])[
   #entry(hint:[追问],en:[The team can now accept 18 false alarms. It wants to catch as much spam as possible.])
   #answer(numbered:false)[Both models qualify. B reaches the limit exactly and catches 27 spam messages, seven more than A.]
   #points([上限包含等号。可行时再比较目标。])
  ]
 ],[
  #topic("C4",[案例二 · 人工复核队列],src:source)[
   #entry(hint:[情境],en:[A team can review 30 flagged messages per batch. A flags 20 spam and 5 legitimate messages. B flags 27 spam and 18 legitimate messages.])
   #entry(hint:[问题],en:[Can reviewers process all flags? What information is needed to estimate the benefit of a partial review?])
  ]
  #topic("C5",[先算工作量，再看收益],src:[据 C4 计算])[
   #tab(3,[Model],[Flags],[Capacity left],[A],[25],[5 slots],[B],[45],[15 short])
   #answer(numbered:false)[A fits the review budget. B leaves 15 flags unchecked. To tell how many spam messages reviewers would catch under B, I need the labels or ranking of the first 30 flags.]
   #points([工作量要把误报算进去。总精度不能直接代替队首精度。])
  ]
  #topic("C6",[变式 · 随机抽查],src:[自拟推导])[
   #entry(hint:[新增条件],en:[Choose 30 of B’s 45 flags uniformly at random.])
   #answer(numbered:false)[Each of the 27 spam messages has a $30/45$ chance of selection. The expected number reviewed is $27 times 30/45 = 18$.]
   #note[期望值不保证某一次抽查恰好得到 18 封。]
  ]
  #topic("C6b",[变式 · 最坏与最好结果],src:[自拟题 · 自拟解答])[
   #entry(hint:[追问],en:[Without assuming a random order, how many spam messages could the first 30 flags contain?])
   #answer(numbered:false)[At most 18 flags are legitimate, so at least 12 must be spam. At most 27 can be spam. Both extremes are possible.]
   #points([区间给出了可能范围，随机抽查才有前述期望。])
  ]
 ],[
  #topic("C7",[案例三 · 测试集比例改变],src:source)[
   #entry(hint:[情境],en:[A new batch contains 700 spam and 700 legitimate messages. Assume A keeps its old recall of $20/30$ and its false positive rate of $5/70$.])
   #entry(hint:[问题],en:[Should the team continue to expect 80% precision?])
  ]
  #topic("C8",[按类别分别估算],src:[据 C7 推导])[
   #entry(hint:[预期命中],en:[$700 times 20/30 approx 466.67$])
   #entry(hint:[预期误报],en:[$700 times 5/70 = 50$])
   #answer(numbered:false)[Using expected counts, precision is about $466.67 / 516.67 approx 90.3%$. A larger share of incoming messages is spam, so more of the flags are true positives.]
   #points([两类样本量相等才能在这里直接约去 700。])
  ]
  #topic("C9",[追问 · 哪个假设最脆弱],src:[自拟解答])[
   #entry(hint:[问题],en:[How would you check the estimate?])
   #answer(numbered:false)[Label a representative sample of both flagged and unflagged messages from the new batch. Recalculate recall and the false positive rate before relying on the estimate.]
   #note[只看已标记邮件，无法得知漏掉了多少垃圾邮件。]
  ]
  #topic("C9b",[变式 · 比例反向移动],src:[自拟题 · 自拟解答])[
   #entry(hint:[追问],en:[Suppose the batch contains 30 spam messages and 700 legitimate ones. Keep both class rates fixed.])
   #answer(numbered:false)[The model would flag about 20 spam messages and 50 legitimate messages. The implied precision falls to $20/70 approx 28.6%$.]
   #points([同样的召回率和误报率，不能保证查准率不变。])
  ]
 ])
#sheet(english, formulas, drawings, cases, toc: false, maximum: 11.7pt)
