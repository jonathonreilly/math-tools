---
name: Simultaneous scaling and bounded error transfers
does: Choose scales and a causal correction rule for a sequence of uncertain edge loads.
use_when: Weighted error costs can be paid from changes of scale and endpoint imbalance.
kind: bound
field: Discrepancy theory
status: proved
checked: CHECKED by Codex by deriving the budget and checking both endpoint updates
source: https://hexagonmath.org/2612.09576v1 pp. 17–19, (28)–(31), Lemmas 20–21
found: 2026-12-28
---

## Statement

**PROVED** (budget form). For \(n\ge1\) ordered edges use \(a_i=\alpha_i e_u-\beta_i e_v\) with distinct endpoints, \(0<\alpha_i,\beta_i\le1\). Fix \(D\ge0,\ 0<\mu\le1\). Suppose nonnegative vector costs \(b_i\) depend continuously on all scales \(1\le\sigma_i(v)\le1+n^2\), satisfying everywhere
\[
 \sum_i\sigma_i\cdot b_i\le D\sum_{i<n}\|\sigma_i-\sigma_{i+1}\|_1+\mu\sum_i|\sigma_i\cdot a_i|.
\]
There are scales for which every stream \(|g_i|\le b_i\) admits corrections \(d_i\), linear in \(g_1,\ldots,g_i\), with \(|d_i|\le\mu\) and every prefix of \(\sum(g_i-d_i a_i)\) bounded coordinatewise in magnitude by \(2D+1\).

## Why it works

**PROVED.** Put \(Q_0=Q_n=0,\ F_i=b_i+Q_{i-1}-Q_i-p_i a_i\). Add \(F_i,\sigma_i-\sigma_{i+1},\sigma_i\cdot a_i\) respectively to scales, interior \(Q_i\) and \(p_i\), clipping each to its box (radii \(D,\mu\) for the last two). Brouwer gives a fixed point. Summation by parts and endpoint saturation yield \(\sum\sigma_i\cdot F_i\le0\).

**CHECKED.** Positive components of \(F\) force the largest scale, negative ones the least. Thus \(n^2\sum F^+\le-\sum F\le n\mu\), summing all coordinates. Set \(P_i=D+Q_i+i/n\) componentwise. Then \(P_{i-1}+b_i\le P_i+p_i a_i\). If \(X\) is previous residual plus \(g_i\), take \(d_i=p_i X(u')/(P_i+p_i a_i)(u')\) at the unique positive coordinate \(u'\) of \(p_i a_i\), or zero for \(p_i=0\). At \(u'\) the new residual has size at most \(P_i(u')\). Elsewhere the negative transfer was already reserved.

## Limits

The budget must hold for all scales, including constant scales. At equal endpoints with equal weights and globally constant scales it allows no positive cost. This does not itself supply the paper's block estimates.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — Open only for signed errors between adjacent scales. Try charging a renormalization remainder to paired transfers. Test constant scales first. Any strictly positive cost on a balanced chain kills that implementation.
