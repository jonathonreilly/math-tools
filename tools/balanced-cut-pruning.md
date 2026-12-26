---
name: Pruning balanced cuts for averaged mixing
does: Turns a flow floor on large cuts into a mean total variation bound for fixed starts.
use_when: Small traps cannot be ruled out and trajectories may leave a good region.
kind: decay-and-gaps
field: Reversible Markov chains
status: proved
checked: Codex checked the overshoot, constants and a reducible countertest by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-typical-start-upper-bound-for-low-temperature-SK-Glauber-dynamics-September-24-2026/paper.pdf §7, pruning lemma and (14)–(15)
found: 2026-12-22
---

## Statement

**PROVED.** On a finite space let $P_t$ be a continuous-time reversible chain with strictly positive stationary probability $\pi$ and exit rates at most $R>0$. Write $q_{ij}=\pi_i c_{ij}$ for off-diagonal rates weighted by $\pi$, and $Q(A,B)=\sum_{i\in A,j\in B}q_{ij}$ for disjoint sets. Let $0<\epsilon<1/3$ and $B>0$. If every cut with $\epsilon\le\pi(A)\le1-\epsilon$ has $Q(A,A^c)>B$, then for $T>0$
\[
 \sum_x\pi_x\|P_T(x,\cdot)-\pi\|_{\rm TV}
 \le \sqrt{2R H(\pi)/T}/B+2\epsilon ,
 \qquad H(\pi)=-\sum_x\pi_x\log\pi_x.
\]

## Why it works

**CHECKED.** From the current set $C$ delete any nonempty $U$ of at most half its mass with internal outgoing flow below $B\pi(U)$. All edges leaving the union of deletions were charged at removal. At the first crossing of $\epsilon$ the union has mass below $(1+\epsilon)/2<1-\epsilon$, impossible. Median coarea on $C$ now gives unnormalized variance at most $2R/B^2$ times the full unordered-edge Dirichlet form.

For the density $f_t^x=P_t(x,\cdot)/\pi$, entropy dissipation bounds the time integral of the average energy of $\sqrt{f_t^x}$ by $H(\pi)/4$. At some common time before $T$, mean retained variance is at most $RH(\pi)/(2TB^2)$. If its square root for start $x$ is $r_x$, Cauchy–Schwarz bounds the retained $L^1$ distance to the squared mean by $2r_x$. Normalization gives TV at most $2r_x+P_t(x,C^c)+\pi(C^c)$. Average using stationarity, then contract to $T$.

## Limits

**CHECKED.** Add an isolated state of mass $a<\epsilon$ to a rapidly mixing connected component. All balanced cuts have positive flow whenever present, while the limiting mean distance is $2a(1-a)$ and the stationary space has dimension two. No worst-start or full spectral conclusion follows. I did not check all probability estimates establishing the SK cut floor in §6.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22) · failed as a direct criterion.** Pruning rare boundary states of the normalized transfer chain can discard an entire near-vacuum eigenvector. The isolated-state test already fails, even when the omitted stationary mass tends to zero.
- **ARGUED · Spin glass mixing (2026-12-22) · open.** Try to sharpen the typical mixing exponent via lower bounds on balanced flows. A rare trap alone cannot refute this target.
