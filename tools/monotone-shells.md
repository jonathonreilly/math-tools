---
name: Fourier reconstruction under decreasing filters
does: Prove absolute continuity from one approximate Fourier band per scale with no rate of convergence of the filters.
use_when: The good portion of a measure shrinks monotonically and the approximation changes at every frequency.
kind: multiscale
field: Fourier analysis
status: proved
checked: Codex checked the finite telescoping identity and obtained a square-summable variant by bounded overlap.
source: [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Falconer-distance-conjecture-in-all-dimensions-September-23-2026/paper.pdf) §11, monotone measure shell criterion [TeX lines 446–575](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Falconer-distance-conjecture-in-all-dimensions-September-23-2026/build/sections/10_assembly.tex#L446-L575)
found: 2026-12-22
---

## Statement

PROVED. Let finite positive Borel measures $\alpha_N$ on $\mathbb R$, $N\ge K$, decrease in measure order to $\alpha_\infty$. For finite complex measures $\tau_N$ suppose
$$
 \sum_N\|\alpha_N-\tau_N\|_{\rm TV}<\infty,\qquad
 \sum_N b_N<\infty,\quad
 b_N=\|\widehat{\tau_N}\|_{L^2(2^{N-1}\le |r|\le 2^{N+1})}.
$$
Then $\alpha_\infty$ has an $L^1$ density. CHECKED extension. It suffices that $\sum b_N^2<\infty$, and monotonicity may be replaced by $\sum\|\alpha_N-\alpha_{N+1}\|_{\rm TV}<\infty$ with the total variation limit, even for complex measures.

## Why it works

CHECKED. Let $Q_N$ have multiplier $\theta(2^{-N}r)$, smooth, one on the unit ball and zero outside radius two. Set $P_N=Q_N-Q_{N-1}$, $\zeta_n=\alpha_n-\alpha_{n+1}$. For finite $M$,
$$
 Q_M\alpha_\infty=Q_{K-1}\alpha_\infty+
 \sum_{N=K}^M[P_N\tau_N+P_N(\alpha_N-\tau_N)]
 -\sum_{n\ge K}(Q_{\min(n,M)}-Q_{K-1})\zeta_n .
$$
Each increment occurs precisely for $N\le n$. Positivity gives summable variation by subtraction of masses. The last series converges in $L^1$ as $M\to\infty$ by the uniform $L^1$ kernel bound and dominated convergence. The error series is absolutely summable in $L^1$. In frequency, at most three summands of the first series overlap at any point, so Plancherel bounds any tail squared by $3\sup_N\|\widehat P_N\|_\infty^2\sum_{\rm tail} b_N^2$, writing $\widehat P_N$ for the multiplier. The distributional limit is therefore locally integrable, and the finite measure gives global $L^1$.

## Limits

There is no rate for the variation tail. Summing $\|\alpha_N-\alpha_\infty\|$ directly may diverge. This does not show an $L^2$ density for the entire measure, positive limiting mass, or a gap in its support. I have not checked the construction of all pair filters in §11.

## Tried on

- Yang–Mills (2026-12-22) — CHECKED failure as a gap test. A smooth density positive arbitrarily near zero and rapidly decaying in Fourier space passes the test without a gap. No order comparison across Wilson cutoffs is known here.
- Pinned distance sets — ARGUED, untested. Keep a single pin with positive limiting mass and summable squared shell norms by integrating the squared estimates in the pin.
