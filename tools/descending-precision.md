---
name: Descending precision budgets for iterated refinement
does: Bound cumulative log-resolution loss polynomially by charging only higher levels of a fixed hierarchy.
use_when: Repeated localization compounds losses because one resolution parameter is reused at every scale.
kind: multiscale
field: Additive combinatorics
status: conditional
checked: Codex derived the explicit recurrence and checked a self-dependence counterexample. The density-increment theorem is unverified.
source: https://arxiv.org/html/2610.17090v1 §8.3.5 on family 159, triangular cells
found: 2026-12-22
---

## Statement

**CITED** architecture, **CHECKED** bookkeeping. Fix $D$ and $p\ge1$. Over at most $N\le Cp$ refinements let $Q_i(t)=\log(2/w_i(t))\ge0$ for $1\le i\le D$. Suppose $Q_i(0)\le P_i(p)$ and
\[
 Q_i(t+1)-Q_i(t)\le R_i(p,Q_{i+1}(t),\ldots,Q_D(t)),
\]
where $P_i,R_i$ are fixed polynomials with nonnegative coefficients. Then $Q_i(t)\le B_i(p)$ throughout, where recursively
$B_i=P_i+Cp\,R_i(p,B_{i+1},\ldots,B_D)$.
In particular $w_i(t)\ge2e^{-B_i(p)}$. For $p=\log(1/\alpha)\ge1$ all inverse widths are at most quasipolynomial in $1/\alpha$.

## Why it works

Start with the highest level, whose increments depend only on $p$. Sum that estimate before descending. The informative choice of variables in the source is a system of cells indexed by exact integer blocks $b_i$ with inequalities of the form $\|b_i-C_i(u,b_{<i})-\ell_i\|_\infty\le w_i$. Center polynomials use lower blocks, while losses of precision may use only higher ones. Preserving integer labels avoids paying again to recover the same precision.

## Limits

Already $Q_1(t+1)-Q_1(t)=Q_1(t)$ with $Q_1(0)=1$ gives exponential precision cost. The fixed number of levels matters. The source's analytic step producing triangular losses, including quantitative lifting, is not established by this recursion.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED, untested.** Draw the dependence of each coarse-field error on earlier resolutions. One feedback loop invalidates this argument. Even polynomial growth in $\log(1/a)$ fails a genuinely uniform bound unless another estimate absorbs it.
- Quantitative multidimensional Szemerédi bounds (2026-12-22) — **ARGUED, untested.** Check whether exact old integer coordinates survive each localization. Any need to resolve them again at their previous inverse width can reintroduce the diagonal term.
