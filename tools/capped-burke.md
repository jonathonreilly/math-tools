---
name: Time reversal with a hard count cap
does: Generate exactly truncated Poisson departures from an exponential queue without feedback.
use_when: A reversible path construction must respect a total budget including its random initial state.
kind: construction
field: Information theory
status: proved
checked: CHECKED the boundary mass and reversed density including zero budget.
source: https://arxiv.org/pdf/2612.40354v1 Lemma 3.1, equations (13)–(20), pp. 9–10
found: 2026-12-26
---

## Statement

**PROVED.** On $[0,T]$, $T>0$, use a work-conserving single server with independent exponential service times of rate $v$. Fix integer $N\ge0$ and $0<\lambda<v$. Set $\rho=\lambda/v$, $Z=\sum_{j=0}^N(\lambda T)^j/j!$. Draw $J$ with probabilities $(\lambda T)^j/(j!Z)$ and independently draw $G_0$ with probabilities $(1-\rho)\rho^g$, $g\ge0$. Start with $G=\min(G_0,N-J)$ jobs and inject $J$ more at independent uniform times in $(0,T)$, all randomness independent of service. The departure process has the law of a rate-$\lambda$ Poisson process conditioned to have at most $N$ events on this interval.

## Why it works

**CHECKED.** A feasible ordered path with $M$ departures and busy time $B$ has density
\[
 Z^{-1} e^{-vB}\rho^G\lambda^J v^M c(G+J),
\quad c(l)=1-\rho\ (l<N),\quad c(N)=1 .
\]
The entire geometric tail lands at the cap. Reversal exchanges $J,M$, preserves busy time, and starts at $G'=G+J-M$. The rate factor is $\rho^{G+J}v^{J+M}$, visibly invariant. The time simplex has unit absolute Jacobian under reflected reversal. Thus departures have the reflected injection law, equal to the injection law. At $N=0$ the empty path has mass one.

## Limits

Conditioning the geometric variable to lie below the residual cap gives a normalizer depending on $J$ alone and breaks the reversal. Nonexponential residual service needs more state. I did not check the full channel coding exponents.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26).** No direct use. A representation cutoff would need a tail correction depending only on a conserved count. Already the spin product with a fundamental can raise or lower the spin, unlike the job balance in this queue.
