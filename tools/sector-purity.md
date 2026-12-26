---
name: Purity from simultaneous symmetry sectors
does: Bound a normalized fourth trace using all binary character correlations and one conditional fourth trace.
use_when: Commuting measure-preserving flips translate the slice labels freely and the transfer kernel is positive semidefinite.
kind: decay-and-gaps
field: Spectral theory and information theory
status: claimed
checked: Fourier and exterior-square argument by hand. Rational grouped sums and budget in Lean (Codex)
source: https://hexagonmath.org/2612.08048v1 §2, Lemmas 4–5 inspire the question. Extension here and in ../work/Sectors.lean
found: 2026-12-26
---

## Statement

CHECKED by hand, derived here. Let $G=(\mathbb Z/2)^k$, $k\ge1$, $d=2^k$, act by measure-preserving transformations on a probability space. Let $\ell$ be a measurable $G$-valued label with $\ell(gx)=g+\ell(x)$. Let $M$ be a real symmetric, entrywise nonnegative, positive semidefinite Hilbert–Schmidt kernel of norm one with $M(gx,gy)=M(x,y)$. Take $X,Y$ with joint density $M(x,y)^2$. For every nontrivial character $\chi$ put
\[
 \rho_\chi=\mathbb E[\chi(\ell(X))\chi(\ell(Y))],\quad
 Q=\sum_{\chi\ne1}\rho_\chi,\quad S=\sum_{\chi\ne1}\rho_\chi^2 .
\]
Let $U$ be the square root of the joint density conditional on $\ell(X)=\ell(Y)=0$ with respect to the restricted reference measures. Set $\delta=1-\operatorname{Tr}U^4$, $L=1-\operatorname{Tr}M^4$. Then $\rho_\chi\ge0$, $1+Q=d\Pr(\ell(X)=\ell(Y))$ and
\[
 \max\left\{\frac{(1+Q)^2\delta}{d^2},\ \frac12\max_{\chi\ne1}\rho_\chi^2\right\}
 \le L\le
 \left((1+Q)\sqrt\delta+\sqrt{S/2}\right)^2
 \le 2(1+Q)^2\delta+S.
\]
The upper estimate requires no conditional sign correlations. For $k=1$ see [folded purity](folded-purity.md) for a stronger lower estimate.

## Why it works

CHECKED. Identify every label cell with the zero cell by the action. The block at $g,h$ is $A_{g+h}$. Finite Fourier transform diagonalizes the operator into positive blocks $E_\alpha=\sum_g\alpha(g)A_g$ on the common zero cell. Use the Hilbert–Schmidt norm throughout. Then
\[
 \sum_\alpha\|E_\alpha\|^2=1,\quad
 \rho_\chi=d\sum_g\chi(g)\|A_g\|^2
   =\sum_\alpha\operatorname{Tr}(E_\alpha E_{\alpha\chi}),\quad
 H=\sum_\alpha E_\alpha=d A_0,\quad \|H\|^2=1+Q .
\]
All the trace pairings are nonnegative. This proves the normalization and $U=H/\sqrt{1+Q}$. Each character furnishes a fair binary table with correlation $\rho_\chi$ and purity $1-\rho_\chi^2/2$. Grouping cells increases purity by [cycle recovery](cycle-recovery.md).

For positive $F$ put $D(F)=\|F\|^4-\operatorname{Tr}F^4=2\|\wedge^2 F\|^2$, by eigenvalues. Write $D_*=\sum_\alpha D(E_\alpha)$, and use unordered distinct sector pairs $i,j$. With $p_{ij}=\|E_i\|\|E_j\|$, $t_{ij}=\operatorname{Tr}E_iE_j$ we have $L=D_*+2\sum p_{ij}^2$.

On antisymmetric tensors $\wedge^2 H$ is the sum of the $\wedge^2 E_i$ and the restrictions $C_{ij}$ of $E_i\otimes E_j+E_j\otimes E_i$. Every summand is positive, so their Hilbert–Schmidt pairings are nonnegative. Tracing the square with the projection $(I-\mathrm{swap})/2$, using $\operatorname{Tr}((A\otimes B)\mathrm{swap})=\operatorname{Tr}AB$, gives
\[
 \|C_{ij}\|^2=p_{ij}^2+t_{ij}^2-2\operatorname{Tr}(E_i^2E_j^2)
 \ \in\ [(p_{ij}-t_{ij})^2,\,2p_{ij}^2].
\]
Indeed $E_i^2\preceq\|E_i\|E_i$ and likewise for $j$. Trace against positive factors in sequence. Also $0\le t_{ij}\le p_{ij}$. These identities extend by common finite-dimensional compression and Hilbert–Schmidt convergence.

Drop cross pairings to obtain $(1+Q)^2\delta=D(H)\ge D_*+2\sum(p_{ij}-t_{ij})^2$. The Euclidean triangle inequality on the coordinates $\sqrt{D_*}$ and $\sqrt2 p_{ij}$ gives $\sqrt L\le(1+Q)\sqrt\delta+\sqrt{2\sum t_{ij}^2}$. Group pairs by character difference. Each $\rho_\chi$ is twice its group sum of $t_{ij}$, hence $4\sum t_{ij}^2\le S$. Conversely use weighted Cauchy–Schwarz on the expansion of $\wedge^2 H$, weight one per diagonal and two per pair. The weights total $d^2$, so $D(H)\le d^2(D_*+\sum\|C_{ij}\|^2)\le d^2 L$.

CHECKED scope. [Lean source](../work/2026-12-26/b12/Sectors.lean) and kernel log prove the rational grouped-sum version of the last upper bound $L\le 2(1+Q)^2\delta+S$ from scalar trace inequalities. The operator proof, square-root refinement and lower bounds are hand arguments.

## Limits

Translation of the labels must hold on one common slice space. A projection to invariant functions alone can miss the other sectors. On eight equally weighted points with a copied label the normalized matrix in orthonormal coordinates is $I_8/\sqrt8$, hence $\delta=0$, all seven correlations are one and $L=7/8$. Conversely independent labels tensor a copied fair bit have all correlations zero and $\delta=L=1/2$. The conditioning event has probability $(1+Q)/d^2$, so growing $d$ can make the test expensive.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Shortlist, open. Use the three spatial SU(2) center flips and the signs of three once-winding fundamental traces at a common slice. Each flip reverses just its corresponding sign. Test the seven products, including the triple product, on the short torus. Then study one block with all signs positive at both ends. The sufficient budget per axis is $1600[2(1+Q)^2\delta+S]\le1$. A large character correlation kills the box. A copied bit kills any argument based solely on those seven moments. This complements the library's invariant-rank bound, which can leave one leading mode per character. No estimate for the Wilson trajectory is asserted.

**CHECKED, combining the tests for eight labels.** On each of the four rectangular doublings, apply [cycle recovery](cycle-recovery.md) to $U$ itself with any finite labels on each side. Let $B$ be its coarse square-root table, $A=1-R(B)$ and $E$ the ordered cycle charge defined there. Then $E/8\le\delta-A\le3E$, so $\delta\le A+3E\le24\delta$. For
\[
 W=2(1+Q)^2(A+3E)+S
\]
we get $L\le W\le3086 L$. Indeed $(1+Q)^2\delta\le64L$ and $S\le14L$, whence the constant $2\cdot24\cdot64+14$. The bound is independent of the resolution of the extra labels. Finding an effective choice is a separate question.

**CITED hypothesis and CHECKED consequence.** Suppose the nonnegative defect $\Phi(D)=16\log Z(D)-\log Z(2D)$ satisfies $\Phi(2D)\le70\Phi(D)^2$ below or at $1/100$, as recorded for periodic SU(2) Wilson theory in LANE, *library/cmtev-skeleton-r1.md*, S12. For the four successive single-axis doublings from a cube, $R_i=Z_{i+1}/Z_i^2$ and $\Phi=\sum_{i=0}^3 2^{3-i}(-\log R_i)$. Thus $1600W_i\le1$ for all axes suffices by $(1599/1600)^{15}\ge100/101$. Conversely a passing box at $D$ satisfies
\[
 1600W_i(32D)\le1600\cdot3086\,\Phi(32D)
 \le\frac{1600\cdot3086}{70}(7/10)^{32}<1
\]
for every such finite labeling at $32D$. Each propagation step remains in range. This gives equivalence for an existential physical size allowing a fixed enlargement, with the original coupling at every step. It gives no same-size necessity. [Lean scalar proof](../work/2026-12-26/b12/Bridge.lean) and kernel log cover the rational inequalities, conditional on the trace and propagation inputs. The analytic proof and application are by hand.
