---
name: Descending precision budgets for iterated refinement
does: Bounds both the number of auxiliary coordinates and the cumulative log-resolution loss by polynomials at fixed depth.
use_when: A density or energy iteration must restart tests at one scale without paying for the current resolution again.
kind: multiscale
field: Additive combinatorics
status: proved
checked: CHECKED by Codex — derived both recurrences and tested diagonal feedback. The analytic construction of increments has not been fully audited.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Quasipolynomial-Bounds-for-Arithmetic-Progressions-September-23-2026/paper.pdf §§2, 4 and 10, structural choices and triangular width bounds
found: 2026-12-27
---

## Statement

PROVED. Fix depth $D$, $p\ge2$ and at most $T\le C(1+p)$ rounds. Level $i=1,\ldots,D$ starts a round with dimension $d_i$ and log inverse width $Q_i=\log(2/w_i)$. Initial dimensions and $Q_i$ are polynomially bounded in $p$. Use the following accounting rules.

1. Each cut consumes one independent direction at its level. Only imports from above can replenish directions during the round. A cut exports at most one copy of that level's ambient block to the next lower level. Add at most $d_0\le (2+p)^C$ fresh coordinates after preparation. Retesting preserves the consumed directions.
2. Given a common structural bound $d_*$, each relative loss satisfies
$$Q_i(t+1)-Q_i(t)\le P_i(p,d_*,Q_{i+1}(t),\ldots,Q_D(t)),$$
with fixed nonnegative-coefficient polynomials. Per-round log side-length costs and thresholds may depend polynomially on all $Q_j,p,d_*$.

Then all dimensions, counts of cuts, log inverse widths, and summed log side costs are bounded by polynomials in $p$ with fixed depth and data. For $p\asymp 2+\log(1/\alpha)$ the inverse widths are at most quasipolynomial in $1/\alpha$.

## Why it works

PROVED. Within one round put $H_{D+1}=0$ and $H_i=d_i+H_{i+1}^2$. At most $H_i$ cuts export at most $H_i$ coordinates each. Thus $d'_i\le d_i+d_0+H_{i+1}^2$. CHECKED. Build an all-round bound $E_i=d_i(0)+T(d_0+\widehat H_{i+1}^2)$, then $\widehat H_i=E_i+\widehat H_{i+1}^2$ downwards, starting at $\widehat H_{D+1}=0$. Use the largest of these bounds for $d_*$. Now descend again with $V_i=Q_i(0)+T P_i(p,d_*,V_{>i})$. Each descent composes only a fixed number of polynomials.

PROVED. The application uses integer slots $b_i$ of weight $i$, spatial variables $u$ of weight one, and residuals $b_i-C_i(u,b_{<i})-\ell_i$ with weighted polynomial degree at most $i$. Simultaneous inner tests have radii $w_i\le1/32$, outer tests $(1+\gamma)w_i$. The increment preserves a strict comparison $\mathbb E f1_{\rm in}>a\,\mathbb E1_{\rm out}$ with a multiplicative gain in $a$, for $0\le f\le1$ supported on a set avoiding nonconstant $k$-term progressions. Keep old integer slots through [exact substitution](affine-sections.md) and [box recentering](box-recentering.md), choose the discount from the structural counts, and charge only **additional** log precision at each weight. Starting at $a=\alpha/2$, fixed gain $1+\eta_k>1$ forces a contradiction after $\lfloor\log(2/\alpha)/\log(1+\eta_k)\rfloor+1$ successful rounds. CITED inputs include the quantitative interval inverse theorem and almost periodicity.

## Limits

CHECKED. If the price of a step can be $Q_i(t)$ at its own level, $Q_i(0)=1$ permits $2^t$. Refreshing the direction space after every test also destroys the cut bound. The recurrence alone gives no increment. The paper's sampling, lifting and return estimates supply separate hypotheses. This extends the earlier library item by giving the structural bound required before precision is scheduled.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED · Draw the dependency graph for a block-field decomposition. Test one return to the coarse field for a cost proportional to the current resolution. Such feedback kills this route. Even a polynomial in the cutoff logarithm needs a compensating decay estimate. Untested.
- Multidimensional Szemerédi bounds (2026-12-27) · ARGUED · Try retaining exact old polynomial coordinates in a corners increment. A fresh copy of every old direction at the same level defeats the bound. Open.
