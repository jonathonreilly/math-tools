---
name: Relative posterior tracking with an affine potential
does: Bound variation of a held nonlinear posterior estimate by physical drift even with repeated filtering.
use_when: A probability has a martingale update followed by a controlled perturbation and near-zero values matter.
kind: bound
field: Online algorithms
status: proved
checked: CHECKED by Codex by expanding the potential and deriving a sharper initialization term
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Squared-logarithmic-randomized-k-server-on-arbitrary-metrics-September-24-2026/Squared-logarithmic-randomized-k-server-on-arbitrary-metrics-September-24-2026.pdf §3, rank tracking and superadditivity
found: 2026-12-22
---

## Statement

PROVED · On a finite filtered horizon let $p_0,p_t^-,p_t\in[0,1]$ be adapted with $\mathbb E[p_t^-\mid\mathcal F_{t-1}]=p_{t-1}$. Write $E=\mathbb E\sum_t|p_t-p_t^-|$. If $\sqrt f$ is $L$-Lipschitz, $f\ge0,\ 0<\xi<1/2$, hold $f(q)$ starting at $q=p_0$. Reset $q=p_t$ when the held value falls outside $[f(p_t)/(1+\xi),(1+\xi)f(p_t)]$. Its expected total variation is at most $5L^2(E+1)/\xi$. Resetting instead on $|p_t-q|>\delta>0$ gives expected count at most $(E+1)/\delta^2$.

## Why it works

CHECKED · Use $p(1-p)+(p-q)^2=(1-2q)p+q^2$. The old reference is predictable, so the filtering step has zero expected cost before testing whether to reset. The drift costs at most its absolute size. A reset releases exactly $(p_t-q)^2$. The 1 in both bounds can thus be replaced by $\mathbb E[p_0(1-p_0)]$. When a factor test fails, the ratio of the squared root difference to the absolute value difference is at least $\xi/(1+\sqrt{1+\xi})^2\ge\xi/5$, including the one-zero case.

## Limits

CHECKED · Charging only the filtering changes on reset events breaks the martingale cancellation. The bound is per tracked probability. A large collection needs a separate summable allocation. I did not check the coupled simplex trackers in §4.

## Tried on

- Yang–Mills (2026-12-22), ARGUED · Auxiliary use only. Reveal the two-copy swap experiment in increasing blocks and hold the conditional swap probability. The bound limits how often a surrogate must be refreshed. A final observation revealing the entire bit costs a single refresh, so this alone fails as an upper bound on distinguishability.
