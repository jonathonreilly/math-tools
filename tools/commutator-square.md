---
name: Absorb a commutator with its inverse-matrix penalty
does: Control a noncommuting cross term by a dimension-free quadratic cost while retaining a signed column weight.
use_when: A supporting matrix is a regularized inverse of a row Gram matrix and a commutator appears alongside its trace penalty.
kind: bound
field: Matrix inequalities and convex geometry
status: proved
checked: CHECKED by Codex, trace sign, two-column bound and limiting sharpness of the algebraic constant, Lean checked the scalar maximum in work/Slots.lean
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-sharp-entropy-bound-and-the-simplex-inequality-for-isotropic-constants-October-5-2026/isotropic-simplex.pdf §3, matrix expansion and commutator estimate in §§3.2–3.3
found: 2026-12-22
---

## Statement

**PROVED** In the source $s=40/37$ and $\alpha=3/40$. **CHECKED** The same pointwise proof works for arbitrary $s,\alpha>0$. Let $X_r$ be a nonempty finite family of real symmetric $m\times m$ matrices, $b$ another real symmetric matrix, and $w_r$ arbitrary real $m\times m$ matrices. Set
$$
 B=\sum_r X_r^2,\quad S=(I/s+\alpha B)^{-1},\quad T=S-I,\quad F=\sum_r X_r w_r,\qquad
 P=\operatorname{tr}(TbBb-TBb^2).
$$
Then
$$
 P=\frac1{2\alpha}\|S^{-1/2}[T,b]S^{-1/2}\|_F^2,\qquad
 -P-2\operatorname{tr}([T,b]F)-\operatorname{tr}(T\sum_r w_r^t w_r)
 \le (1+s/8)\sum_r\|w_r\|_F^2 .
$$
The estimate integrates directly for fixed $X_r$ and square-integrable $b,w_r$.

## Why it works

**CHECKED** Diagonalize $S$. Each pair $i<j$ in $P$ contributes $(S_i-S_j)(B_j-B_i)b_{ij}^2=(S_i-S_j)^2b_{ij}^2/(\alpha S_iS_j)$. Optimize the first two terms over the skew matrix $S^{-1/2}[T,b]S^{-1/2}$ to get at most $2\alpha\|\operatorname{skew}(S^{1/2}FS^{1/2})\|_F^2$, with $\operatorname{skew}(Y)=(Y-Y^t)/2$.

The block row $X=(X_1,\ldots,X_l)$ has orthogonal rows of lengths $\sqrt{B_i}$. Project the stacked columns of the $w_r$ onto these normalized row directions, completing zero rows orthonormally, and call the coefficients $z_{ij}$. Then $F_{ij}=\sqrt{B_i}z_{ij}$. With $u_i=S_i/s$ one has $\alpha S_iB_i=1-u_i$. Combining the skew square and the signed column weight, the pair $(z_{ij},z_{ji})$ has diagonal $1-su_iu_j$ and off-diagonal $-s\sqrt{u_i u_j(1-u_i)(1-u_j)}$. For $z=\sqrt{u_iu_j}$, its top eigenvalue is bounded by $1+s(z-2z^2)\le1+s/8$ since $(1-u_i)(1-u_j)\le(1-z)^2$. Remaining components cost at most one.

## Limits

**CHECKED** The coefficient is a supremum even in dimension two. Choose distinct $u_1,u_2$ tending to $1/4$, one diagonal $X=\sqrt B$ with $B_i=(1/u_i-1)/(\alpha s)$, and $w$ supported on the two off-diagonals with opposite values. This chooses the top pair eigenvector. For distinct $S_i$ the free entry $b_{12}$ realizes the optimizing skew matrix, though it can diverge in the limit. At a tie that commutator vanishes. This is a sharpness test of the unrestricted inequality only. I did not check the later one-variable interval certificates.

## Tried on

- **ARGUED** Yang–Mills (2026-12-22), untested for a blocked covariance expansion. Search for the exact signed $P$ term with $S^{-1}$ affine in the same Gram matrix that produces $F$. Kill the use if the two matrices involve different intermediate ensembles or the sign reverses. Commutativity alone leaves this estimate valid, so a separate group-dependent gain is required.
- **ARGUED** Stability of sharp entropy inequalities (2026-12-22), test whether positivity of the discarded commutator square forces near alignment of a transport Jacobian and its first-order Gaussian part. Small spectral gaps are the first obstruction.
