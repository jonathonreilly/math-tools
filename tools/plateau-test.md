---
name: A tail test for saturated square costs
does: Decide a uniform smallness condition on a double family of scale sums by inspecting a single index at a time.
use_when: A passive error at each scale costs the smaller of one and the square of a growing multiplier times a decreasing envelope.
kind: multiscale
field: Nonlinear waves
status: proved
checked: Codex by hand, both implications and an integral bound on the tail
source: https://hexagonmath.org/2612.08138v1 §3, Realization theorem and lemma just after Intrinsic criterion
found: 2026-12-26
---

## Statement

PROVED. Let $a>1,w_0=1,\sum_{j\ge0}w_j<\infty$ and $0<d w_j\le w_{j+1}\le w_j$ with $ad>1$. For real $J\to\infty$,
$$
 \sup_{\ell\ge0}\frac{\sum_{j\ge0}\min\{1,(J^2 a^\ell w_j)^2\}}{J^2 a^\ell w_\ell}\longrightarrow0
$$
if and only if for every $\epsilon>0$ there is $B>0$ such that for all nonnegative integers $\ell,j$,
$$
 j\ge B a^\ell w_\ell\quad\Longrightarrow\quad (j+1)w_j\le\epsilon w_\ell.
$$

## Why it works

CHECKED. Assume the ratio is at most $\epsilon$ for $J\ge Q>0$. If $J^2 a^\ell w_j\ge1$, all $j+1$ preceding terms including this one are saturated. Therefore $j\ge\epsilon Q^2 a^\ell w_\ell$ forces $Q^2 a^\ell w_j<1$. Test again at $J=(a^\ell w_j)^{-1/2}$ to recover the tail test.

Conversely, for desired error $\delta$, take $\epsilon=\delta/4$, $Y=\epsilon J^2 a^\ell w_\ell$. Uniformly for large $J$, $Y\ge1$ and $Y\ge B a^\ell w_\ell$ since $a^\ell w_\ell\ge1$. Below $n=\lceil Y\rceil$ pay at most $2Y$. From $n$ onward pay at most $Y^2\sum_{j\ge n}(j+1)^{-2}\le Y^2/n\le Y$.

## Limits

Slow, long plateaus can violate the relative test even when the sequence is summable. The power two matters in summing the tail. This is a criterion for this schedule, without a necessity claim for other constructions. I did not verify the full realization theorem.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No current input of this form. If a scale decomposition yields such a square cost, test its longest plateaus against the tail condition before attempting a uniform estimate. Summability at a fixed bare coupling would be insufficient.
