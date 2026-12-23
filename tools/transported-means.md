---
name: Testing a covariant mean by averaging over path origins
does: Reduces a block Poincaré bound for a prescribed matrix mean to a mean-square lower bound on small matrices.
use_when: Orthogonal edge transports vary, and pointwise alignment of a hierarchical mean with a single fine frame is hard to prove.
kind: bound
field: Lattice gauge theory
status: conditional
checked: Codex derived this variant by hand from the cited block and path methods. Checked the 5^4 path count by enumeration and integer arithmetic in Lean. No proof that the Wilson row passes.
source: Method sources https://github.com/scottnarmstrong/balaban-lean/blob/493e9eb97292ebf6070c1c217a09bcf1adc23857/Balaban/Green/BlockPoincare.lean#L533-L577 and https://github.com/marikgoldstein/qed3-mass-gap/blob/ae798153b56caf21b5efdfac843fa8aeece07744/paper/mass_gap_abelian_higgs_3d.pdf Appendix C. Local comparison with LANE library/lc-u.md §3 and library/fan-ext.md §§9–10. The following variant is a local derivation.
found: 2026-12-22
---

## Statement

**CHECKED · hand derivation.** In a $d$-dimensional lattice cube of side $l\ge2$, write $n=l^d$. Vectors $u_x$ lie in real Euclidean spaces of equal dimension. Edge transports are isometries with inverse on reversal. Let $J_z(x)$ transport from $z$ to $x$ in fixed coordinate order along a shortest path. Put
\[
 E=\sum_{\{x,y\}}\|u_x-U_{x\leftarrow y}u_y\|^2,\quad
 C_l=d(l-1)\frac{2\lfloor l^2/4\rfloor}{l},\quad
 e^2=\frac1{n^2}\sum_{z,x}\|u_x-J_z(x)u_z\|^2 .
\]
Use internal undirected edges once. Then $n e^2\le C_l E$. With $\mu_z=n^{-1}\sum_x J_z(x)^*u_x$,
\[
 0\le\sum_x\|u_x\|^2-\sum_z\|\mu_z\|^2\le C_l E .
\]
For **any prescribed** $r u=n^{-1}\sum_x A_xu_x$, $\|A_x\|\le1$, square real matrices between the site and common output fibres, put
\[
 B_z=n^{-1}\sum_x A_x J_z(x),\qquad
 \gamma=n^{-1}\sum_z s_{\min}(B_z)^2.
\]
Then
\[
 \sqrt\gamma\,\|u\|_{\rm rms}\le\|ru\|+2e,\qquad
 n^{-1}\sum_x A_x A_x^*\succeq \gamma I .
\]
In particular on $\ker r$ one has $\sum_x\|u_x\|^2\le4 C_l E/\gamma$ if $\gamma>0$.

## Why it works

**CHECKED** Transport the edge increments to a common endpoint and apply Cauchy–Schwarz over at most $d(l-1)$ edges. A fixed edge in direction $i$ at cut $m$ is used by $2m(l-m)l^{d-1}$ ordered pairs. Each transverse coordinate fixes one endpoint and leaves the other free. For each $z$ the best constant approximation to $J_z(x)^*u_x$ is $\mu_z$ and $u_z$ is a competitor. This proves the first two estimates.

Set $e_z^2=\operatorname{avg}_x\|u_x-J_z(x)u_z\|^2$. Reverse triangle in the $x$ norm gives $|\|u_z\|-\|u\|_{\rm rms}|\le e_z$. Also $\|B_z u_z-ru\|\le e_z$. Thus $s_{\min}(B_z)\|u\|_{\rm rms}\le\|ru\|+2e_z$. Take the root mean square over $z$. Matrix Jensen gives $B_zB_z^*\preceq\operatorname{avg}_x A_xA_x^*$ for every $z$.

**CHECKED · bump variant.** For $b_x\ge0$ averaging to one define $B^b_z=\operatorname{avg}_x b_x A_xJ_z(x)$, $\gamma_b=\operatorname{avg}_z s_{\min}(B^b_z)^2>0$. At least a fraction $\gamma_b/(2-\gamma_b)$ of roots have $s_{\min}^2\ge\gamma_b/2$ since all squares are at most one. If the mean over roots of a nonnegative frame cost is at most $H$, one of those roots costs at most $(2-\gamma_b)H/\gamma_b$. For it $b_xJ_z(x)(B^b_z)^{-1}$ is an exact right inverse of $r$ at site $x$ in the sense of a family of columns.

## Limits

**CHECKED** No curvature smallness was used. The hypotheses pay for the chosen row. A flat connection and $A_x$ alternating between opposite signs on an even cube give $\gamma=0$ and admit a nonzero constant in the kernel. The penalty $\sum_z\|\mu_z\|^2$ can have higher rank than one block mean and cannot simply replace the prescribed constraint.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open for LANE's actual hierarchical row.** In lc-u.md (3.2) and fan-ext.md (9.6), try bounding $\gamma,\gamma_b$ and the averaged frame cost instead of aligning every site. Test a rough block with one concentrated curvature sheet. A sequence with either average tending to zero kills this sufficient test. It would supply the site estimate in (10.1) on the specified kernel once the identifications hold. The other gauge and bond estimates remain separate.
- **CHECKED · Four-dimensional trial block (2026-12-22), worked for the all-root penalty.** At $l=5$, $C_l=192/5$. [Enumeration](../work/qed3/b00/paths.py) gave 2,000 edges and maximum use 1,500. See [Budget.lean](../work/qed3/b00/Budget.lean) for the cut arithmetic and the paired Gaussian calculation.
