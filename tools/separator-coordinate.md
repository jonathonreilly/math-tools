---
name: One extra coordinate for fractional separator weights
does: Reduce a fractionally weighted overlap estimate to the unweighted vector inequality with an exact quadratic rebate.
use_when: Two induction regions must share all internal separator edges without reducing crossing weights.
kind: algebraic
field: Extremal graph theory
status: proved
checked: Codex checked all pair types and the squared sum identity
source: https://hexagonmath.org/2612.05929v1 §4, Claims 4.3–4.4, pp. 7–8
found: 2026-12-22
---

## Statement

PROVED. Let $v_i$ be nonnegative-coordinate Euclidean vectors of norm at most one, $S$ a set of $k$ indices and $0\le p\le1$. For a fixed list of pairs with nonnegative coefficients let $E$ sum the weighted $\sqrt{1-\langle v_i,v_j\rangle}$, and $E_p$ multiply only the terms internal to $S$ by $p$. If $cE+\|\sum v_i\|^2\le B$ holds for all such assignments in arbitrary dimension, $c\ge0$, then
$$
 cE_p+\Big\|\sum_{i\notin S}v_i+p\sum_{i\in S}v_i\Big\|^2\le B-k^2(1-p^2).
$$

## Why it works

CHECKED. Append zero off the set and replace each vector on it by $(pv_i,\sqrt{1-p^2})$. Internal deficits scale by $p^2$, mixed inner products decrease, and the common new coordinate contributes $k^2(1-p^2)$. The paper splits the separator in proportion to shore sizes so weighted vector sums recombine by Cauchy–Schwarz.

## Limits

The universal bound must tolerate one more dimension. A negative mixed inner product reverses the needed inequality. The source uses positive p, and zero follows by continuity.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED. Open for nonnegative square-root likelihood vectors of two competing gluings. Test a single cross term after centering. A negative inner product kills that implementation.
