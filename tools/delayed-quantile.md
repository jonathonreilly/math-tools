---
name: Closing a front-speed estimate by one delayed quantile
does: Turn a bulk estimate at a single time from one deterministic profile into a long-time bound for the maximum.
use_when: A monotone translation-equivariant process has dissipative exponential drift except for a bulk order statistic.
kind: decay-and-gaps
field: Interacting particle systems
status: proved
checked: CHECKED by Codex the deterministic domination, Markov restart and integrated comparison.
source: https://arxiv.org/abs/2612.39963 §5 Lemmas 5.2, 5.4–5.6 and Proposition 5.7, §6 Lemma 6.1 and proof of Proposition 1.2 pp. 21–23
found: 2026-12-26
---

## Statement

PROVED (extracted). Let \(X_t\) be a time-homogeneous Markov process on \(N\) real positions, monotone in decreasing-coordinate order after sorting, equivariant under common translations. For \(\mu>0,\ 0<\delta<1,\ c\in\mathbb R\), set \(Q(x)=x_{(\lceil\delta N\rceil)}\) in decreasing order, \(S(x)=N^{-1}\sum_i e^{\mu x_i}\), \(y(t)=E[e^{-\mu ct}S(X_t)]\). Assume \(y\) finite continuous and for every \(0\le r\le t\)
\[
 y(t)-y(r)\le\int_r^t[-b y(s)+E e^{\mu(Q(X_s)-cs)}]\,ds,\quad b>0.
\]
Set \(\zeta_j=\mu^{-1}\log(N/j)\). If some \(h>0\) gives \(a=e^{-\mu ch}E_\zeta e^{\mu Q(X_h)}<b\), then for every \(\gamma\ge0\) with \(\gamma+a e^{\gamma h}\le b\),
\[
 y(t)\le e^{-\gamma(t-h)}\max_{[0,h]} y\quad(t\ge h),\qquad
 \limsup_{t\to\infty} E\max_i X_t(i)/t\le c-\gamma/\mu
\]
assuming integrability of the maximum.

## Why it works

CHECKED. Since \(j e^{\mu x_{(j)}}\le NS(x)\), every profile is dominated by \(\zeta+\log S(x)/\mu\). Restarting at \(s-h\) bounds the bad term by \(a y(s-h)\). A strict multiple of the exponential envelope cannot have a first contact. At contact the delayed value is strictly smaller, so on a left neighborhood the integrated difference decreases. Let the multiple decrease to one. Jensen contributes just \(\log N/\mu\) before dividing by time.

For the paper's Brownian model with triple rate \(N/3\), the lower particle jumps to the highest with probability \(\theta\), otherwise the median. The rank split loses \(2\delta N/(N-2)\) in drift. The profile tends to the capped exponential tail. To pass from convergence in probability to the exponential moment, split at \(\log N/\mu+R\). Below this moving cutoff an exceptional probability \(e^{-c' N}\) absorbs \(Ne^{\mu R}\). Above it the \(e^{-\mu z}\) factor in (35) cancels the moment weight, leaving a Gaussian tail integral tending to zero with \(R\).

## Limits

Choose the delay before sending \(N\) large and take long time at each fixed \(N\). The prefactor need not be uniform in \(N\). I did not verify all generator estimates or the cited hydrodynamic and front limits.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · Open test for the ordered singular values of a Wilson slab. Keeping a trace budget through a restart costs a harmonic sum if one uses only the pointwise \(1/j\) envelope. Kill the direct transplant on arbitrary spectra. A uniform summable improvement after one fixed physical delay or an order-preserving bound on cumulative tails is needed. CHECKED in [the finite rank test](rank-after-doubling.md) that half-time purity controls the squared tail after doubling. The leading sum remains open for Wilson transfer.
