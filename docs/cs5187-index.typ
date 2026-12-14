// Compiled with cs5187.typ --input edition=book. Each row links to two destinations.
#import "../skills/openbook-3col-aqua/assets/sheet.typ": *
#let band(title) = block(width: 100%, fill: P.band, stroke: P.band-stroke, inset: .52em,
  text(font: (hei,cjk), fill: P.title, weight: "bold", size: 1.04em, title))
#let route(title, cue, k, ..qs) = block(width: 100%, inset: (y: .6em), stroke: (bottom: .4pt + P.edge))[
  #text(font: (hei,cjk), fill: P.title, weight: "bold")[#title]
  #v(.32em)
  #cue
  #v(.38em)
  原理 #jump(k) #h(1fr) 例题 #qs.pos().map(jump).join([　])
]
#let routes = [
  #band([#mark("INDEX", [按考点查找])按考点查找 · Topic index])
  #route([卷积与互相关], [核翻不翻？第一格如何计算？], "K1", "C1", "C2", "C4")
  #route([输出尺寸], [步长或补零有变化，输出还一样吗？], "K2", "C3", "C5")
  #route([最大池化与平均池化], [同一个窗口怎样取值？何时会重叠？], "K3", "P1", "P2")
  #route([纯平移估计], [从匹配点求位移、最小二乘解与残差。], "K4", "T1", "T2", "T3")
  #route([角点与窗口], [看图判断平坦区、边缘、角点。窗口多大合适？], "K5", "H1", "H2", "H5")
  #route([角点判据], [用最小特征值还是 Harris 响应？], "K6", "H3", "H4")
  #v(.85em)
  #band([纸质版 · 按编号翻查])
  #v(.5em)
  *第 2 页*　知识点　左 K1–K2　中 K3–K4　右 K5–K6
  #v(.47em)
  *第 3 页*　习题　左 C　中 P、T　右 H
  #v(.6em)
  #points([只记得英文时，查右侧词表。每行第一个编号看原理，第二个编号看例题。], [习题标题右侧的 K 编号可返回对应知识点。])
]
#let term(word, zh, k, q) = block(width: 100%, inset: (y: .63em), stroke: (bottom: .25pt + P.edge),
  grid(columns: (1fr,2.7em,2.7em),align: (left+horizon,center+horizon,center+horizon),
    vocab(word,zh),jump(k),jump(q)))
#let head(range) = band([#range #h(1fr) 原理　例题])
#let words-a = [
  #head([英文检索 · A–L])
  #letter("A")
  #term([average pooling],[平均池化],"K3","P1")
  #letter("C")
  #term([convolution],[卷积],"K1","C1")
  #term([corner],[角点],"K5","H1")
  #term([cross-correlation],[互相关],"K1","C4")
  #letter("D")
  #term([determinant],[行列式],"K6","H4")
  #term([displacement],[位移],"K4","T1")
  #letter("E")
  #term([edge],[边缘],"K5","H1")
  #term([eigenvalue],[特征值],"K6","H3")
  #letter("F")
  #term([flat region],[平坦区],"K5","H1")
  #letter("G")
  #term([gradient],[梯度],"K5","H2")
  #letter("H")
  #term([Harris response],[角点响应],"K6","H4")
  #letter("K")
  #term([kernel],[卷积核],"K1","C1")
  #letter("L")
  #term([least squares],[最小二乘法],"K4","T2")
  #term([local maximum],[局部极大值],"K6","H4")
]
#let words-m = [
  #head([英文检索 · M–Z])
  #letter("M")
  #term([match],[匹配点对],"K4","T1")
  #term([max pooling],[最大池化],"K3","P1")
  #term([minimum eigenvalue],[最小特征值],"K6","H3")
  #letter("O")
  #term([output size],[输出尺寸],"K2","C3")
  #term([overlap],[重叠],"K3","P2")
  #letter("P")
  #term([padding],[边界填充],"K2","C5")
  #term([pooling],[池化],"K3","P1")
  #letter("R")
  #term([residual],[残差],"K4","T3")
  #letter("S")
  #term([stride],[步长],"K2","C5")
  #term([structure tensor],[结构张量],"K5","H2")
  #letter("T")
  #term([threshold],[阈值],"K6","H3")
  #term([trace],[迹],"K6","H4")
  #term([translation],[平移],"K4","T2")
  #letter("W")
  #term([window size],[窗口大小],"K5","H5")
  #letter("Z")
  #term([zero padding],[零填充],"K2","C5")
]
#let sized(body) = text(size: 1.14em, body)
#let lookup = side([CS5187 · 考点索引与单词表], [点击编号查原理或看例题　｜　知识点在第 2 页，习题在第 3 页],
  sized(routes), sized(words-a), sized(words-m))

#let card(id, title, letter-code, qs, body) = topic(id, title, src: [词表 #jump(letter-code) · #jump("INDEX")])[
  #body
  #v(.45em)
  #band([相关例题　#qs.map(jump).join([　])])
]
#let pair(a,b) = text(size: 1.19em, stack(spacing: 1.45em, a, b))
#let notes = side([CS5187 · 知识点汇编], [点题号看计算过程　｜　点字母回到词表，点 INDEX 返回考点索引],
  pair(
    card("K1", [卷积与互相关 · Convolution], "C", ("C1","C2","C4"))[
      #entry(hint: [看动词], en: [For convolution, rotate the kernel by 180° before multiplying. For cross-correlation, keep its original orientation.])
      $ K = mat(a,b;c,d) quad arrow.r quad K_("rot") = mat(d,c;b,a) $
      #entry(hint: [逐项相乘], en: [Align the weights with the patch. Multiply corresponding entries, then add all products to obtain one output value.])
      #answer(numbered: false)[A kernel with 180° rotational symmetry gives the same output for both operations. An antisymmetric kernel reverses the sign.]
      #entry(hint: [验算], en: [For a constant patch of intensity $c$, the output equals $c$ times the sum of all kernel weights. A zero-sum kernel therefore returns zero.])
      #points([先比较核旋转前后的数值。只有翻转后等于原核的相反数，才可据此直接取负。])
    ],
    card("K2", [输出尺寸 · Stride & padding], "S", ("C3","C5","P2"))[
      #entry(hint: [先看参数], en: [For an input of length $N$, use kernel size $k$, stride $s$ and padding $p$ on each side. Assume unit dilation and count only complete windows.])
      $ N_("out") = floor((N + 2p - k) / s) + 1 $
      #entry(hint: [为什么加一], en: [The quotient counts how many steps the window can take. The starting position adds one more output.])
      #answer(numbered: false)[For a 5 × 5 image and a 3 × 3 kernel, stride 1 without padding and stride 2 with one pixel of padding both give 3 × 3 outputs. The windows cover different pixels.]
      #entry(hint: [代入], en: [With $N=5,k=3,s=2,p=0$, windows start at 0 and 2 in zero-based coordinates. The last one ends at 4.])
      #points([高和宽单独算。最后一步放不下完整窗口时，按向下取整规则舍去。])
    ]),
  pair(
    card("K3", [最大与平均池化 · Pooling], "P", ("P1","P2"))[
      #entry(hint: [取什么值], en: [Max pooling keeps the largest activation in each window. Average pooling takes the arithmetic mean of the values in the window.])
      $ mat(1,2;5,4) quad arrow.r quad max = 5 quad "mean" = (1+2+5+4)/4 = 3 $
      #entry(hint: [移多少格], en: [Stride controls the step between window starts. With a 2 × 2 window, stride 2 gives disjoint windows and stride 1 gives overlapping windows.])
      #answer(numbered: false)[An activation can be the maximum in several overlapping windows. A constant window gives the same result for both pooling rules.]
      #entry(hint: [常见误读], en: [A 2 × 2 window does not imply a stride of 2. Read the stride before counting output cells.])
      #points([每个通道分别处理。先标出每个窗口的左上角，再按题目要求取最大或平均。])
    ],
    card("K4", [纯平移与残差 · Least squares], "L", ("T1","T2","T3"))[
      #entry(hint: [先定方向], en: [Let $p_i$ be a source point and $q_i$ its match. Under pure translation all points share one displacement $t$. Write $d_i = q_i - p_i$.])
      $ E(t) = sum_i norm(d_i - t)^2 quad t^* = 1/n sum_i d_i $
      #entry(hint: [取平均], en: [Setting the derivative to zero gives $n t = sum_i d_i$. Average the horizontal and vertical components separately.])
      #answer(numbered: false)[At the optimum, the residual vectors sum to zero. Their squared lengths need not sum to zero unless every observed displacement is identical.]
      #entry(hint: [反向检验], en: [Reversing every match negates the fitted translation and preserves the sum of squared errors.])
      #points([以上推导默认等权、至少一对匹配点。若加入旋转或缩放，模型就变了。])
    ]),
  pair(
    card("K5", [窗口与结构张量 · Window], "W", ("H1","H2","H5"))[
      #entry(hint: [怎样构造], en: [For each pixel in the window, form the outer product of its gradient $g_i = (I_x,I_y)^T$ with itself. Sum the products with nonnegative weights $w_i$.])
      $ M = sum_i w_i g_i g_i^T quad E(u,v) approx vec(u,v)^T M vec(u,v) $
      #entry(hint: [怎样读图], en: [For small shifts, a flat patch changes little in any direction. An edge changes mainly along its normal. A corner changes in two independent directions.])
      #answer(numbered: false)[A window that is too small can miss one arm of a corner. A large window may mix different structures and make the corner harder to localize.]
      #entry(hint: [检查], en: [The matrix must be symmetric and positive semidefinite. A negative eigenvalue suggests an error beyond rounding.])
      #points([先求每个像素的外积。把梯度先相加再做外积，会引入多余的交叉项。])
    ],
    card("K6", [两种角点判据 · Harris], "H", ("H3","H4"))[
      #entry(hint: [最小特征值], en: [If the rule is $min(lambda_1,lambda_2)>tau$, both eigenvalues must exceed the threshold. Equality fails a strict test.])
      $ R = det(M) - k thin "tr"(M)^2 $
      #entry(hint: [Harris 响应], en: [Use $det(M) = lambda_1 lambda_2$ and $"tr"(M) = lambda_1 + lambda_2$. Compare the score with the specified Harris threshold.])
      #answer(numbered: false)[With eigenvalues 6 and 4, the smaller eigenvalue is 4. For $k = 0.04$, the Harris score is $24-0.04 times 100=20$. These two tests use different quantities.]
      #entry(hint: [边缘反例], en: [If one eigenvalue is zero and the other is large, the determinant vanishes and $R$ is negative for $k>0$.])
      #points([超过阈值只得到候选点。若要求非极大值抑制，还要和邻域响应比较。])
    ]),
)
