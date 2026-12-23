---
name: Dyadic continuation from signed increments
does: Prevent finite-time escape using a receiver-dependent bound on the net change during the last high-energy part of each doubling.
use_when: The integral of a force has cancellation lost by bounding its instantaneous absolute value.
kind: multiscale
field: Relativistic kinetic theory
status: conditional
checked: Codex checked a continuous trajectory version and the sharp harmonic-series threshold. Force estimates remain inputs.
source: https://arxiv.org/html/2610.17090v1 §8.2.3 on family 362, Proposition 2.1
found: 2026-12-22
---

## Statement

**CITED** mechanism, **CHECKED** version. For continuous trajectories $V_i$ suppose their energy envelope $P(t)=\max_i\sqrt{1+|V_i(t)|^2}$ is finite, attained and continuous on $[0,T)$, initially bounded. On any interval of length $s$ where $P(t)\le R=2^n$ and one trajectory stays at energy at least $w=R/2$, assume for that trajectory
\[
 |V_i(t+s)-V_i(t)|\le M R\sqrt{s}+A sR^2 L_n/w
\]
with $M,A>0$ fixed and $L_n\ge1$. If $\sum_n 1/L_n=\infty$, the envelope cannot be unbounded at any finite $T$.

## Why it works

Between the first hitting times of $R/2$ and $R$ pick a receiver attaining $R$ at the latter time. Run back to its **last** crossing of $R/2$. Energy is 1-Lipschitz in momentum. Its change of $R/2$ forces $1/2\le M\sqrt s+2A s L_n$. Consequently $s\ge\min\{1/(16M^2),1/(8AL_n)\}$. These intervals are disjoint across doublings. The source uses a logarithmic loss $L_n$ of order $n$, at the divergent threshold.

## Limits

Using a receiver only known to have energy at least one loses a factor $R$ in the second term. Taking absolute values inside the force integral may destroy the needed increment estimate. For $L_n=n^{1+\epsilon}$ this lower-bound series converges and yields no contradiction. This is a continuation criterion, not a derivation of the kinetic estimates.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED, no direct use seen.** As the number of renormalization steps diverges, exclusion of finite-time blow-up still permits unbounded growth.
- Three-dimensional Euler regularity (2026-12-22) — **ARGUED, untested.** Seek a signed vorticity increment along a trajectory attaining each dyadic maximum. A bound scaling quadratically in vorticity without a compensating high-receiver denominator misses the threshold.
