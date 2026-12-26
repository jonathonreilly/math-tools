---
name: Cumulative contraction by sparse block edits
does: Create a strict sublinear negative margin on every long prefix without changing limiting averages.
use_when: A bounded log-growth sequence has nonpositive upper average and whole symbolic blocks can be replaced.
kind: multiscale
field: Smooth dynamics
status: proved
checked: CHECKED by Codex by summing the dyadic error and bounding the cost of changes of density
source: https://hexagonmath.org/2612.08364v1 · §5, cumulative contraction subsection
found: 2026-12-26
---

## Statement

PROVED (sequence version). For a bounded real sequence with $S_n=\sum_{i<n}a_i$ and $\limsup S_n/n\le0$, suppose one may replace consecutive blocks by the constant $-b$, $b>0$. Then one can edit a density-zero set, using blocks of length $\lfloor\sqrt N\rfloor$ plus at most one shorter block per dyadic interval $[N,2N)$, so $\tilde S_n\le-c n(\log n)^{-1/4}$ for all large n and some $c>0$. Bounded additional total error per block, uniformly also on partial blocks, is harmless.

## Why it works

Choose dyadic $\eta_N\downarrow0$ dominating $(\log N)^{-1/4}$ and $\sqrt{\sup_{l\ge N}(S_l/l)_+}$, slowed to $\eta_{2N}\ge(1-\tau)\eta_N$ for small τ. Edit blocks independently with probability $\eta_N$. Total variance on a scale is $O(N^{3/2})$ for both length edited and sum. CITED maximal inequality gives simultaneous prefix errors at most $O(N^{7/8})$ with positive probability. Fix good choices separately.

CHECKED. Summation by parts on the retained fraction gives terminal cost at most $n\eta_N^2$. The junction terms are bounded by $C\tau\sum_{M\le N}M\eta_{M/2}=O(\tau N\eta_N)$ over dyadic M since $1/[2(1-\tau)]<1$. Negative replacements pay at least $bn\eta_N-O(1)$. First choose τ small, then N large. Edited lengths are $o(n)$ by the same summation.

## Limits

This produces no fixed negative asymptotic rate. The source uses exponential variation to justify bounded block errors, which needs checking in each application. I did not verify realization by diffeomorphisms.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Failed as a stand-alone gap mechanism. The rate per step still tends to zero and editing Wilson weights changes the target theory.
