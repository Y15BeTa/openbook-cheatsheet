// From the repository root: typst compile --root . docs/vision.typ vision.pdf
// Adapted study examples. Questions and explanations are unofficial.
#import "../skills/openbook-3col-aqua/assets/sheet.typ": *
#let cue(label, body) = entry(hint: label, en: body)
#let check(body) = block(width:100%, above:.42em, text(font:(hei,cjk),size: .88em,fill:P.zh)[#body])
#let card(id,title,kind,body) = topic(id,title,src:kind,body)
#let edge = [
  #card("Q-01",[NMS · 边缘细化与检测框去重],[步骤题])[
    #cue([题干])[A detector returns two boxes for one car. How does suppression differ here and in Canny edge detection?]
    #answer(
      [In Canny, compare each gradient magnitude with its two neighbours along the gradient direction. Suppress non-maxima to thin the edge.],
      [For boxes of the same class, keep the highest-scoring box. Discard boxes whose IoU with the kept box exceeds the threshold. Repeat on the remaining boxes.])
    #cue([代入])[The scores are 0.94 and 0.81. Their IoU is 0.72. At a threshold of 0.50, only the first box survives.]
    #cue([先后顺序])[In Canny, thin the responses before applying double thresholds and hysteresis. A weak edge can survive if it connects to a strong one.]
    #check[易错 · Canny 沿梯度方向比较。检测框用分数排序，用重叠率决定是否抑制。]
  ]
  #card("Q-02",[Gaussian derivative 与 LoG],[比较题])[
    #cue([题干])[A smoothed intensity profile contains a step. What evidence would each derivative give for an edge?]
    #answer(numbered:false)[A first derivative measures directional change. Look for a local peak in gradient magnitude. The Laplacian of Gaussian is a second-order, isotropic filter. Look for a sign change in its response.]
    #cue([写公式])[For a smoothed image $L$, compare $sqrt(L_x^2 + L_y^2)$ with $nabla^2 L = L_(x x) + L_(y y)$.]
    #cue([反例])[The sequence $(-2,0,3)$ crosses zero. The sequence $(2,0,3)$ only touches it.]
    #v(.35em)
    #table(columns:(1fr,1fr,1fr),align:center,inset:3pt,stroke:.4pt+P.edge,
      [Operator],[Order],[Edge cue],[Gradient],[First],[Peak],[LoG],[Second],[Zero crossing])
    #v(.35em)
    #cue([斑点检测])[For blob detection, look for extrema of the scale-normalized LoG over space and scale.]
    #check[检查 · 单个零值不能证明零交叉，必须看两侧符号。]
  ]
]
#let features = [
  #card("Q-03",[Harris · 角点与阈值],[判据题])[
    #cue([题干])[A window has the structure tensor shown below. Does it pass the minimum-eigenvalue test at both thresholds?]
    $ M = mat(6,2;2,3), quad tau in {1,3} $
    #answer(
      [The trace is $9$ and the determinant is $6 times 3 - 2^2 = 14$.],
      [The characteristic equation is $lambda^2 - 9 lambda + 14=0$. The eigenvalues are $7$ and $2$.],
      [The smaller eigenvalue is $2$. The window passes at $tau = 1$ and fails at $tau = 3$ under the strict rule $lambda_min > tau$.])
    #cue([区分边缘])[One large and one near-zero eigenvalue indicate an edge. Two small values indicate a flat region. A corner needs strong changes in both directions.]
    #check[辨析 · 这里用最小特征值。若题目要求 Harris 响应，另算 $R = det(M) - k space "tr"(M)^2$。]
  ]
  #card("Q-04",[SIFT · 不变性与匹配],[解释题])[
    #cue([题干])[Why can SIFT match a rotated, resized patch? Which candidate pair passes a ratio test below 0.8?]
    #answer(numbered:false)[SIFT selects a characteristic scale and aligns the descriptor with a dominant orientation. Gradient normalization reduces sensitivity to changes in contrast.]
    #v(.35em)
    #table(columns:(1fr,1fr,1fr,1fr),align:center,inset:3pt,stroke:.4pt+P.edge,
      [Nearest],[Second],[Ratio],[Decision],[10],[11],[0.91],[Reject],[10],[25],[0.40],[Accept])
    #v(.35em)
    #cue([解释])[The second pair has a more distinctive nearest neighbour, even though both nearest distances are 10.]
    #cue([写出假设])[Use $d_1 / d_2$ with $0 <= d_1 <= d_2$ and $d_2 > 0$. A tie at zero gives no unique match.]
    #check[易错 · 最近距离除以次近距离。主方向对齐只处理平面内旋转。]
  ]
]
#let compute = [
  #card("Q-05",[GLCM · 灰度共生矩阵],[手算题])[
    #cue([题干])[Count ordered horizontal pairs one step to the right. Normalize the matrix using grey levels 0 and 1.]
    $ I = mat(0,0,1;1,0,1), quad d=(0,1) $
    #answer(
      [The top row gives $(0,0)$ and $(0,1)$. The bottom row gives $(1,0)$ and $(0,1)$.],
      [Use the source intensity as the row index and the target intensity as the column index. Divide each count by four.])
    $ C = mat(1,2;1,0), quad P = 1/4 mat(1,2;1,0) $
    #cue([验算])[The entries of $P$ sum to one. Reversing the offset transposes the count matrix.]
    #cue([方向性])[Here $P_(0 1) = 1/2$ but $P_(1 0) = 1/4$. They need not be equal for a directed offset.]
    #check[易错 · 每行末尾没有右邻居。有向计数不用补反向。]
  ]
  #card("Q-09",[RANSAC · 至少采样几次],[概率题])[
    #cue([题干])[An affine fit needs three non-collinear matches. With a 60% inlier rate, how many trials give at least a 99% chance of one all-inlier sample?]
    #answer(numbered:false)[Assume independent trials, independent draws and no degenerate samples. A clean triple has probability $0.6^3 = 0.216$. All $N$ trials fail with probability $0.784^N$.]
    $ N = ceil((log(0.01))/(log(0.784))) = 19 $
    #cue([检查边界])[With 18 trials the success probability is about 98.75%. With 19 it reaches 99.02%.]
    #cue([后续步骤])[Score each fit by its inlier count at a fixed residual threshold. Refit the model to the largest consensus set.]
    #check[易错 · 向上取整。换成单应矩阵时先检查最小样本数，不能照搬三点。]
  ]
]
#sheet(side([CS5187 · Vision and Image · 习题速查], [个人复习笔记改编 · 六道示例题 · 非官方答案],edge,features,compute),toc:false)
