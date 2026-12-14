// From the repository root: typst compile --root . --pdf-standard a-2u --input theme=color docs/cs5187.typ cs5187.pdf
// Add --input edition=book for the linked vocabulary, notes and exercises.
// Use theme=mono for monochrome. Original practice data, diagrams and solutions.
#import "../skills/openbook-3col-aqua/assets/sheet.typ": *

#let book = sys.inputs.at("edition", default: "page") == "book"
#let concept(code) = if book { [#jump(code) · ] }
#let column(..items) = stack(spacing: .66em, ..items.pos())
#let ask(body) = entry(hint: [题干], en: body)
#let solve(body) = answer(numbered: false, body)
#let note(body) = points(body)
#let tiles(rows, focus: (), w: 1.95em) = {
  let n = rows.first().len()
  grid(columns: (w,) * n, gutter: .13em,
    ..rows.flatten().enumerate().map(((i, x)) => {
      let chosen = i in focus
      block(width: 100%, inset: (y: .19em), fill: if chosen { P.title },
        stroke: .46pt + if chosen { P.title } else { P.edge },
        align(center, text(weight: "bold", fill: if chosen { white } else { P.ink }, str(x))))
    }))
}
#let panel(label, body) = stack(dir: ttb, spacing: .36em,
  text(size: .92em, weight: "bold", fill: P.title, label), body)
#let row(..cells) = align(center, grid(columns: (auto,) * cells.pos().len(),
  align: center + horizon, column-gutter: 1.25em, ..cells.pos()))
#let image5 = ((8,8,2,2,2),(8,8,2,2,2),(8,8,8,2,2),(8,8,8,2,2),(8,8,8,2,2))
#let conv = column(
  topic("C1", [卷积前，核要怎么翻？], src: [#concept("K1")Convolution])[
    #ask[Convolve the image $I$ with $K$ at stride 1 without padding. Which weights act on the first window?]
    #row(panel([Image $I$], tiles(image5, focus: (0,1,2,5,6,7,10,11,12))),
      panel([Kernel $K$], $mat(-1,0,1;-2,0,2;-1,0,1)$),
      panel([Rotated $K$], $mat(1,0,-1;2,0,-2;1,0,-1)$))
    #solve[For convolution, rotate the kernel by *180°*. Align the rotated kernel with the highlighted patch and sum the elementwise products.]
    #note[上下、左右各翻一次。这里核上下对称，翻完看起来只有左右交换。]
  ],
  topic("C2", [左上角的 18 从哪来？], src: [#concept("K1")First response])[
    #ask[Compute the first response for the patch in #jump("C1"). Show the contribution of each row.]
    $ (8-2) + 2(8-2) + (8-8) = 6 + 12 + 0 = 18 $
    #solve[The centre column has zero weight. The bottom row contributes zero because its left and right pixels are equal. The first output is *18*.]
    #note[核中央一列全为零。先算每行左减右，再按 1、2、1 加权。]
  ],
  topic("C3", [滑完整幅图，输出有多大？], src: [#concept("K2")Valid output])[
    #ask[Give the complete output and explain why its middle column has the largest response in every row.]
    $ n = floor((5 - 3) / 1) + 1 = 3 quad Y = mat(18,24,6;6,24,18;0,24,24) $
    #solve[The output is *3 × 3*. In the middle column, every row of each window has an intensity drop of 6. The weighted sum is always $(1+2+1) times 6 = 24$.]
    #note[右下角也等于 24。检查左下角，三行左右像素都相同，响应为 0。]
  ],
  topic("C4", [互相关为什么刚好反号？], src: [#concept("K1")Cross-correlation])[
    #ask[Apply $K$ directly to the same patches. Does every kernel give the negative of the convolution result?]
    #solve[Here the unflipped kernel equals the negative of the rotated one. Cross-correlation therefore gives *−18* at the first position and $-Y$ overall. A kernel unchanged by a 180° rotation gives identical results for both operations.]
    #note[先看题干要求的运算，再看核的对称性。对照 #jump("C2") 检查符号。]
  ],
  topic("C5", [步长和补零怎样改变尺寸？], src: [#concept("K2")Stride & padding])[
    #ask[Keep the same image and kernel. Set the stride to 2 and pad each side with one zero pixel. Find the output size and the first response.]
    $ n = floor((N + 2p - k) / s) + 1 = floor((5 + 2 - 3) / 2) + 1 = 3 $
    #solve[There are *three positions per axis*. The shape matches #jump("C3"), but the sampled patches differ because the first window now includes zeros.]
    $ mat(0,0,0;0,8,8;0,8,8) quad arrow.r quad 0 + 2(0-8)+(0-8) = -24 $
    #note[这里膨胀率为 1。高、宽分别计算，最后加 1 才算上起始窗口。]
  ],
)
#let pool-fit = column(
  topic("P1", [最大池化和平均池化各取什么？], src: [#concept("K3")Pooling])[
    #ask[Apply $2 times 2$ max and average pooling with stride 2 and no padding. Give both outputs.]
    #row(panel([Input], tiles(((1,2,6,2),(5,4,0,4),(2,2,8,0),(2,2,4,4)), focus: (0,1,4,5))),
      panel([Max], tiles(((5,6),(2,8)),focus:(0,))),
      panel([Average], tiles(((3,3),(2,4)),focus:(0,))))
    #solve[The first window contains 1, 2, 5 and 4. Max pooling keeps the peak, *5*. Average pooling gives equal weight to each entry, giving *3* as the mean.]
    #note[深色格对应同一个窗口。左下全是 2，两种池化结果相同。]
  ],
  topic("P2", [步长改为 1，窗口怎样移动？], src: [#concept("K3")Overlap])[
    #ask[Keep the input in #jump("P1"). Find the new output shape and the full max-pooled map. Explain the first row.]
    #solve[There are *3 × 3* valid windows. The first three span columns 1–2, 2–3 and 3–4. Their maxima are *5, 6 and 6*. The same 6 appears in two overlapping windows.]
    $ Y_("max") = mat(5,6,6;5,8,8;2,8,8) $
    #note[每次向右移一格。用 #jump("C5") 的尺寸公式，取核宽 2、补零 0。]
  ],
  topic("T1", [三对匹配点，位移往哪算？], src: [#concept("K4")Translation])[
    #ask[Model each match as $q_i approx p_i + t$. Compute the three observed displacements.]
    #table(columns: (1fr,1fr,1fr), inset: .22em, align: center, stroke: .45pt + P.edge,
      table.header([*Source* $p_i$],[*Target* $q_i$],[*Shift* $d_i$]),
      [(1, 2)],[(4, 3)],[(3, 1)], [(4, 1)],[(6, 3)],[(2, 2)], [(2, 5)],[(6, 5)],[(4, 0)])
    #solve[Subtract each source point from its target. In pixels the shifts are *(3, 1), (2, 2) and (4, 0)*.]
    #note[按题干从源图到目标图。若求反向平移，两个分量都要变号。]
  ],
  topic("T2", [最小二乘为什么取平均？], src: [#concept("K4")Least squares])[
    #ask[Estimate one translation for #jump("T1") by minimizing the sum of squared residuals. Show the normal equation.]
    $ E(t) = sum_(i=1)^3 norm(d_i - t)^2 quad nabla E = 2 sum_(i=1)^3 (t - d_i) = 0 $
    #solve[Setting the gradient to zero gives $3t = (9,3)$. The least-squares translation is the mean displacement, *3 pixels right and 1 down*, with the positive $y$-axis pointing down.]
    #note[纯平移只有两个未知量。横向、纵向分别求均值，不能平均位移长度。]
  ],
  topic("T3", [怎样快速验算平移结果？], src: [#concept("K4")Residuals])[
    #ask[Compute the residual vectors and the minimum sum of squared errors for #jump("T2").]
    $ d_i - t quad arrow.r quad (0,0), quad (-1,1), quad (1,-1) $
    #solve[The residuals sum to zero. Their squared lengths add up to *4 square pixels*. One translation cannot fit all three matches exactly.]
    #note[向量和为零可验算最优解。若问每对点的平均平方误差，再除以 3。]
  ],
)
#let patch(inside) = grid(columns: (1.23em,) * 5, gutter: .09em,
  ..range(25).map(i => rect(width: 1.23em, height: .86em, stroke: .35pt + P.edge,
    fill: if inside(calc.rem(i, 5), calc.floor(i/5)) { P.title } else { white })))
#let corners = column(
  topic("H1", [平坦区、边缘、角点怎么分？], src: [#concept("K5")Window shift])[
    #ask[Which patch is easiest to localize in two dimensions? Consider small shifts in different directions.]
    #row(panel([Flat], patch((x,y) => false)), panel([Edge], patch((x,y) => x >= 2)),
      panel([Corner], patch((x,y) => x >= 2 and y >= 2)))
    #solve[The *corner* changes under shifts in both directions. A flat patch changes very little. A straight edge changes across the edge but barely changes along it.]
    #entry(hint: [特征值], en: [Flat → both small. Edge → one large, one small. Corner → both large. See #jump("H3") for a numerical test.])
    #note[沿竖直边缘上下移动，窗口几乎不变。角点能同时约束两个方向。]
  ],
  topic("H2", [从四个梯度构造结构张量], src: [#concept("K5")Structure tensor])[
    #ask[Use unit weights for the gradients $(2,0), (1,1), (0,2), (0,0)$. Compute the second-moment matrix.]
    $ M = sum_i g_i g_i^T = mat(sum I_x^2, sum I_x I_y; sum I_x I_y, sum I_y^2) = mat(5,1;1,5) $
    #solve[The diagonal entries are $4+1=5$ and $1+4=5$. Only the gradient $(1,1)$ contributes to the cross term, so *both off-diagonal entries are 1*.]
    #note[每个像素先做外积再求和。两个非对角元相等，可检查抄写错误。]
  ],
  topic("H3", [最小特征值刚好等于阈值呢？], src: [#concept("K6")Eigenvalue test])[
    #ask[For #jump("H2"), apply the strict rule $lambda_min > tau$ at $tau = 3$ and $tau = 4$.]
    $ det(M - lambda I) = (5-lambda)^2-1=0 quad arrow.r quad lambda = 6, 4 $
    #solve[The smaller eigenvalue is *4*. The window passes at 3 and fails at 4 because equality does not satisfy a strict inequality.]
    #note[先圈出题干中的大于或大于等于。要求 Harris 响应时，用 #jump("H4")。]
  ],
  topic("H4", [换成 Harris 响应，还能通过吗？], src: [#concept("K6")Harris score])[
    #ask[Use the matrix in #jump("H2") with $k=0.04$. Does it pass a Harris score threshold of 15?]
    $ R = det(M) - k thin "tr"(M)^2 = 24 - 0.04 times 10^2 = 20 $
    #solve[The score is *20*, which exceeds 15. This window is a corner candidate. To retain a local maximum, compare its score with neighbouring scores.]
    #note[行列式等于特征值之积，迹等于两者之和。可用 #jump("H3") 的 6 和 4 验算。]
  ],
  topic("H5", [窗口越大，定位越准吗？], src: [#concept("K5")Window size])[
    #ask[A small window covers only one arm of the corner in #jump("H1"). What changes as the window grows?]
    #solve[One arm looks like an edge. Including both arms adds gradients in two directions and can raise the smaller eigenvalue. Too large a window may mix unrelated edges and blur the corner location.]
    $ E(u,v) approx vec(u,v)^T M vec(u,v) $
    #entry(hint: [局部近似], en: [Here $E$ is the sum of squared intensity differences for a small shift $(u,v)$.])
    #note[解释题先说明原窗口漏掉的方向，再说明扩大窗口的收益与代价。]
  ],
)
#let practice = side([CS5187 · Vision and Image · 期末计算题速查],
  [C 卷积　 P 池化　 T 纯平移　 H 角点检测　｜　据个人考后回忆选题 · 数据与解答自拟],
  conv, pool-fit, corners)
#if book {
  import "cs5187-index.typ": lookup, notes
  sheet(..series((lookup,), (notes,), (practice,)), minimum: 8pt, maximum: 8.2pt)
} else {
  sheet(practice, minimum: 8pt, maximum: 8.2pt)
}
