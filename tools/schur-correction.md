---
name: Uniform rank correction inside a matrix subspace
does: Repairs a vanishing Schur residual by a small structured perturbation even with unbounded leading blocks.
use_when: Approximate low rank must become exact without leaving a linear space.
kind: algebraic
field: Matrix analysis
status: proved
checked: Codex derived a direct quadratic remainder and a uniform perturbation bound
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Hyperbolicity-Cones-Without-Semidefinite-Lifts-October-5-2026/nonliftable-hyperbolicity.pdf §3, Uniform rank correction and Finite inverse limits
found: 2026-12-26
---

## Statement

**PROVED** for Hankel matrices. **CHECKED** the proof gives this general version. Let $W,K$ be fixed finite-dimensional real Euclidean spaces and $\mathcal H\subset\operatorname{Sym}(W\oplus K)$ linear, with restriction to $K\times K$ onto $\operatorname{Sym}(K)$. Write $Y_i\in\mathcal H$ in blocks $[A_i,B_i;B_i^T,D_i]$. Assume $A_i$ invertible with uniformly bounded inverses, $F_i=A_i^{-1}B_i\to0$ and $S_i=D_i-B_i^TF_i\to0$. Then for all sufficiently large $i$ there is $\Delta_i\in\mathcal H$ of norm at most $2\|E\|\|S_i\|$ for any fixed linear right inverse $E$ of restriction, such that $Y_i+\Delta_i$ has rank $\dim W$, kernel tending to $K$ and inverse leading block changed by $o(1)$.

## Why it works

**CHECKED.** Drop subscripts. For a perturbation with blocks $a,b,d$, eliminate first with the old graph $F$, then with the perturbed leading block. The exact new residual is
\[
S+d-b^TF-F^Tb+F^TaF-(b-aF)^T(A+a)^{-1}(b-aF).
\]
Set $\Delta=Ez$, so $d=z$. On the ball $\|z\|\le 2\|S\|$ the last term has Lipschitz constant $O(\|S\|)$ by the inverse identity, with constants depending only on the inverse bound and $E$ once $\|F\|\le1$. Thus subtracting the new residual from $z$ contracts by at most $1/2$ eventually and maps the ball into itself. At its fixed point the new kernel is the graph of $-(A+a)^{-1}(B+b)$, tending to zero. The inverse difference is bounded by $2\|A^{-1}\|^2\|a\|$.

## Limits

For degree-two Hankel forms the required surjectivity follows by dualizing injectivity of multiplication on $\operatorname{Sym}^2 K$. Neither the conditioning of that restriction as dimension varies nor positivity of indefinite inputs is supplied. The paper next normalizes translations and dilation to obtain finitely many projective inverse limits, a separate hypothesis for separation.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, untested. A possible repair of a finite representation truncation with exact linear Ward constraints. Test the restriction map on the eliminated modes first. Rank deficiency or a diverging right inverse defeats this use. Exact low rank of a Wilson transfer operator is not expected.
