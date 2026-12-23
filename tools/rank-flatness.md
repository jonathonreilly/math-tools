---
name: Extremal rank increments force a Euclidean cube
does: Turn equality in an averaged rank-distance bound into an exact rank metric on all pairs.
use_when: Your admissible metrics satisfy CAT(0) quadrilateral comparison and resist strict contraction at every matrix size.
kind: rigidity
field: Metric geometry
status: proved
checked: Codex checked normalization, finite saturation, the rank-one exchange and the sign contradiction. CAT(0) embedding of tensor metrics is cited.
source: https://github.com/anthropics/formal-math/blob/main/vp-vnp/paper.pdf pp. 29–31, Theorem D.2, with C.3–C.4
found: 2026-12-22
---

## Statement

**PROVED** within Theorem D.2. For an integer $m\ge3$ map all binary $m\times m$ matrices into a CAT(0) space, writing $d$ for the pulled-back distance. Put $D_r^2=\mathbb E_{a,W}d(a,a+W)^2$, for independent uniform $a$ and uniform rank-$r$ matrix $W$. Then $D_m^2\le mD_1^2$. Equality forces
\[
 d(a,b)^2=D_1^2\operatorname{rank}(a-b)
\]
for every pair. If $D_1>0$ the diagonal matrices are vertices of a solid isometric Euclidean cube of side $D_1$ in the target (extend by geodesics).

## Why it works

**CHECKED** core. Take $U,V$ transversal, meaning their ranks add on summation. Apply the squared quadrilateral inequality around $a,a+U,a+U+V,a+V$. In characteristic two both diagonal differences are $U+V$. Uniform transversal pairs have uniform marginals at each prescribed rank, and a uniform sum at the combined rank by change of bases. Hence $D_{i+j}^2\le D_i^2+D_j^2$. Equality at $m$ forces equality at every split and every quadrilateral by finite averaging.

Write $n(W)=d(a,a+W)^2$ and $B(U,V)=(n(U+V)-n(U)-n(V))/2$. Opposite sides agree. The two diagonal squares sum to $2n(U)+2n(V)$. Applying this also based at $a+V$ to $U,V+W$ gives $n(U+V+W)-\sum_{\rm pairs}n(U+V)+\sum n(U)=0$ on rank-additive triples. Thus $B$ adds on transversal sums.

With one argument fixed of rank one, rewrite $ux^\top+vy^\top=u(x+y)^\top+(u+v)y^\top$ in a transversal triple. The difference in the first two evaluations at $x,x+y$ is independent of $x$ and reverses sign under $x\mapsto x+y$. Hence it vanishes. The same works for columns. In the quotient by the fixed row or column line any two distinct nonzero classes permit such a move, and equal classes can be joined via a third vector. Symmetry and a common transverse rank-one witness make $B$ constant on transverse rank-one pairs. Moving the base by one argument reverses its sign by the diagonal identity. A rank-two move also reverses it by additivity but equals two rank-one moves. Thus this constant is zero. Repeat the exchange for $n$ itself and translate the base to get the formula. The cube filling uses **CITED** flat rectangles, C.4(f).

## Limits

To get a strict *uniform* deficit by contradiction one needs closedness after scaling to $D_1=1$, compactness of the finite distance arrays and exclusion of the extremizer. In the paper the alternative is to exploit flatness. No exclusive dichotomy or numerical deficit is proved. A general Lie group lacks the binary exchange identity.

## Tried on

- **Yang–Mills (2026-12-22) — ARGUED, failed as a generic group test.** The construction on central signs would also work in U(1). Flat diagonal cubes say nothing about the cost of off-center holonomies.
- **Nonlinear spectral gaps (2026-12-22) — ARGUED, open.** Test a closed class of target metrics for absence of even one normalized rank configuration before attempting quantitative contraction.
