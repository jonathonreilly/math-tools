---
name: Simultaneous Euclidean comparison of sparse cone tests
does: Dominate many positive support tests by one centered Euclidean configuration with prescribed lengths.
use_when: Individual triangle comparisons would disagree on shared vectors.
kind: comparison
field: CAT(0) geometry and tensor rank
status: proved
checked: Codex checked the separation contradiction and the Helly dimension count
source: https://hexagonmath.org/2612.05939v1 §4, Lemma 5 and Theorem 6, pp. 6–8 and Appendix E and https://hexagonmath.org/2612.05934v1 §16, Theorem 16.1, pp. 56–59
found: 2026-12-22
---

## Statement

PROVED. In a complete CAT(0) metric cone with root $o$, write $|y|=d(y,o)$, $[y,z]=(|y|^2+|z|^2-d(y,z)^2)/2$, $L_y(b)=\max_{|z|\le1}\sum_j b_j[y_j,z]$. Let $L_y(\mathbf1)=0$. Given finitely many nonnegative tests $b_s$, draw a bipartite graph between tests and indices at nonzero entries. If deleting degree-zero or degree-one vertices repeatedly leaves at most four vertices **on one side**, there are Euclidean $Y_j$ with
$$
|Y_j|=|y_j|,\quad \sum Y_j=0,\qquad \big|\sum_j b_{sj}Y_j\big|\ge L_y(b_s)\quad\text{for all }s.
$$
One may first merge groups of rows supported on the same triple into one pattern row on that triple. The four-vector case also follows from the other paper for all tests.

## Why it works

Seek $G\succeq0$ with fixed diagonal, $G\mathbf1=0,\ b_s^TG b_s\ge L_y(b_s)^2$. The key is transposition of the support pattern. In the cone let $F_y(b)$ maximize $2\sum b_j[y_j,z]-|z|^2$. Its length is $L_y(b)$ and its bracket dominates the weighted bracket sum by strong concavity. Column comparison, split in the tangent cone at $F_z(a)$ into radial and balanced transverse parts, gives a Euclidean matrix $E$ with column lengths $|z_s|$ and
$d(F_z(c_j),F_z(a))\le|E(c_j-a)|$ for columns $c_j$ of the test matrix.

CHECKED central contradiction. Separation of infeasible Gram constraints and rescaling rows give $B=(b_s^T)$ and diagonal $D$ with $|Bx|^2\le x^TDx$ on $\mathbf1^\perp$, yet $\sum L_y(b_s)^2>\sum D_{jj}|y_j|^2$. When $D\ge0$, choose probability $p$ with $Dp$ constant. Then $a=Bp,\ B-a\mathbf1^T=UD^{1/2}$ with $\|U\|\le1$ by subtracting $p\sum x_j$. For $z_s=F_y(b_s)$, sum the bracket inequalities, subtract the common test point using balance and apply Cauchy–Schwarz. This gives
$\sum|z_s|^2\le(\sum D_{jj}|y_j|^2)^{1/2}\|EU\|_F$, impossible since $\|EU\|_F^2\le\sum|z_s|^2$. The source handles one negative diagonal by appending a singleton row.

A singleton test is automatic. Transpose to get one arbitrary test. With three vectors the balanced Gram is unique, so transpose again for three arbitrary tests. With four vectors there are six off-diagonal unknowns and four independent row-sum equations. Helly in dimension two completes the proof. Peel singleton rows and transpose to peel columns.

## Limits

All tests must have nonnegative coefficients. I did not separately verify the extra-row tangent adjustment, the full block extension or the arithmetic case exclusions for the rank theorem. The conclusion only compares specified sums.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED. Open for a tangent cone of conditional laws if a balanced barycenter exists. Write the actual replica tests before fitting a Gram matrix. Signed differences or a large irreducible incidence graph invalidate this sufficient criterion.
