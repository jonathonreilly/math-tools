---
name: A rising activation threshold after a quiet interval
does: Convert a bound on large updates and a local drift bound into eventual absence of large updates.
use_when: Updates occur on separate local clocks and a small average residual need not imply a small final residual.
kind: local-to-global
field: Stochastic games
status: proved
checked: Codex unrolled the centered recursion and verified the first-reactivation contradiction pathwise.
source: https://arxiv.org/pdf/2612.40623#page=57 Lemma 8 (35), rule (9), Theorem 15 proof (98)–(103), pp. 57–58
found: 2026-12-26
---

## Statement

**PROVED** mechanism in the proof of Theorem 15. **CHECKED** deterministic version for one state and any finite number of players. On visits \(k=0,\ldots,N-1\) each has probability vector \(\pi_k\), vector \(r_k=(1-\omega)r_{k-1}+\omega u_k,\ r_{-1}=0,\ 0<\omega<1\), with \(\pi_k\cdot u_k=0\) and \(g_k=(\pi_k-\pi_{k+1})\cdot r_k\ge0\). Activate when \(G_k=\lambda\pi_k\cdot r_k-\min_a r_k(a)>b_k\), where \(\lambda>0\) and \(b_k\) is nondecreasing.

Let \(L\ge1\) be an integer. If at most \(J\) visits among the first \(2L(J+1)\le N\) have any activation, some interval \([h-L,h+L)\) there has none. Assume on such an interval, for every player,
\[
 \lambda\sum_{\ell<h}(1-\omega)^{h-\ell}g_\ell\le D,\quad
 b_{h+L}-b_h\ge D+E .
\]
When \(h+L<N\), require also \(\|r_k-r_h\|_\infty\le E\) for every \(k\ge h+L\) with no activation on \([h-L,k)\). Then there is no later activation. If \(h+L=N\) no threshold comparison is needed.

## Why it works

Partition into disjoint intervals. Exact centering gives
\(-\pi_k\cdot r_k=\sum_{\ell<k}(1-\omega)^{k-\ell}g_\ell\) by induction. At the first possible return,
\(G_k\le-\min r_k\le G_h+D+E\le b_k\).
The first half of the interval discounts the past, the second lets the threshold rise. In the paper a draw of action \(a\) with positive probability \(\pi_k(a)\) gives a centered sample of the form \(c_k(e_a/\pi_k(a)-\mathbf1)\).

## Limits

Drift control must include the candidate return time and external state changes. A previously saturated threshold has no room for positive errors. I checked the stopped local-index construction in (40)–(41) for measurability, not every constant of the high-probability Nash bound.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, untested for scale iteration. A finite total budget for large deviations plus summable drift might let one select a stable range. Test whether the next-scale error remains bounded after an arbitrarily long run of small steps. Fixed positive error per step defeats this use. No such Wilson budget is established.
