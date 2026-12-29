---
name: A second Wick field removes repeated edges
does: Express the simple weighted two-factor count as an expectation of single-vertex quadratic polynomials.
use_when: A Gaussian pairing formula gives the desired degree constraint but also counts double edges.
kind: algebraic
field: Enumerative combinatorics
status: proved
checked: CHECKED by Codex by coefficient extraction and testing two vertices.
source: https://doi.org/10.5281/zenodo.25650709 §5.2, (5.3)–(5.5), pp. 7–8
found: 2026-12-26
---

## Statement

**PROVED** by coefficient extraction. On $N$ labeled vertices take complex symmetric off-diagonal weights $w_{uv}=1+tY_{uv}$ with $Y_{vv}=0$. Let $s$ be a standard scalar Gaussian, $g$ a formal centered Gaussian of covariance $tY$, and $\zeta$ a formal centered Gaussian with zero diagonal covariance and off-diagonal covariance $-w_{uv}^2/2$, all independent. Evaluate by bilinear Wick contractions. Then
$$
\sum_{\substack{F\ \mathrm{simple\ spanning}\\\deg_F\equiv 2}}\prod_{e\in F}w_e
=\mathbb E\prod_v\left(\frac{(s+g_v)^2-1}{2}+\zeta_v\right).
$$

## Why it works

**CHECKED.** In the quotient $x_v^3=0$ extract $\prod x_v^2$ from $\prod_{u<v}(1+w_{uv}x_ux_v)$. Its logarithm terminates at
$$
\tfrac12(\sum x_v)^2-\tfrac12\sum x_v^2+\tfrac t2 x^TYx-\tfrac12\sum_{u<v}w_{uv}^2 x_u^2x_v^2.
$$
The last term is precisely the cumulant of $\sum\zeta_v x_v^2$. With two vertices the first field contributes $w_{12}^2/2$ and the second cancels it. For $Y\mathbf1=0$, one can further insert $\exp(-c\sum g_v)$ for any scalar $c$ before integrating out $g$ because the sum pairs to zero with everything. This lets the paper cancel a linear term at each site before square completion.

## Limits

Zero diagonal with nonzero off-diagonal covariance is not a real probability law. Taking absolute values prematurely loses the correction. The separate large zero-free disk and resulting asymptotic enumeration were not independently verified.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, failed for a direct Wilson expansion. An edge can carry arbitrarily many incidences. The quotient by cubic powers already discards legal terms. Potentially useful only for an independently isolated degree-two contribution.
