---
name: Charging return traces to one random target order
does: Obtain a cover lower bound retaining the first hit and using different return horizons at successive discoveries.
use_when: A reversible chain has significant return probabilities at several incompatible time scales.
kind: multiscale
field: Finite Markov chains
status: proved
checked: Codex · checked the sign of the even truncation and the order of conditioning
source: https://hexagonmath.org/2612.09400v1 §9, resistance and a permutation of targets
found: 2026-12-29
---

## Statement

PROVED · Finite increment version. Let $P$ be a finite irreducible reversible transition matrix with stationary law $\pi$, started at stationarity. Let $S$ be a target class of size $s\ge2$, $b_i=E_\pi T_i$ with time zero counted, $w=\max_S b_i-\min_S b_i$ and $\pi^\pm=\max_S\pi_i,\min_S\pi_i$ respectively. Put $Q_m=\sum_{t=0}^{m-1}P^t$, $a^-(m)=\min_{i\in S}Q_m(i,i)$. For arbitrary deterministic positive even $m_j$, $2\le j\le\lfloor s/2\rfloor$, the mean cover time of $S$ is at least
$$s^{-1}\sum_{i\in S} b_i+\sum_{j=2}^{\lfloor s/2\rfloor}\left[\frac{a^-(m_j)/\pi^+-w/2}{j}-\frac{m_j}{(s-j+1)\pi^-}\right]_+.$$

## Why it works

CHECKED · On mean-zero functions $(I-P)^{-1}\succeq Q_m$ since $\lambda^m/(1-\lambda)\ge0$. For $f=1_i/\pi_i-1_j/\pi_j$, the inverse quadratic form is commute time. Directed hitting time adds $b_j-b_i$ to commute time before halving.

Permute the targets independently and stop when each successive prefix has been visited. The next target is still new with unconditional probability $1/j$ by symmetry. Use the strong Markov property with the list fixed. For the negative off-diagonal term drop the event indicator before averaging the next target over unused labels. Its cost follows from row sum $m_j$. Each increment is also nonnegative. Pick its best horizon separately, then sum.

## Limits

The residual label need not be uniform given that it is new. Odd truncations may fail at negative eigenvalues. The paper weights classes by stationary mass so their first hits recover a Kemeny term. I did not check the full multiscale bin count or the directed limit theorem.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) No direct use. A lower bound on cover time from returns has the wrong direction for the needed upper bound on excited transfer mass. Reversibility alone does not fix that.
