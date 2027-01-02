---
name: Finite extinction by variable exponential weights
does: Convert a family of tail bounds with a smallness condition into exact vanishing after finite time.
use_when: Larger nonresonant weights cost polynomial factors but a decaying error can absorb those factors.
kind: rigidity
field: Unique continuation
status: proved
checked: CHECKED here, summability by a monotone power majorant
source: https://arxiv.org/pdf/2612.36411 Prop 4.10, pp. 22–24, especially (4.14)–(4.15)
found: 2026-12-27
---

## Statement

PROVED in the paper's parameter regime. CHECKED general implication. Let $D:[T_0,\infty)\to[0,\infty)$ be nonincreasing and tend to zero. Fix $a,\epsilon>0$, $b\ge0$, $C\ge1$. For every sufficiently large $T$ and half-integer $\rho\in\mathbb N+1/2$ with $\rho\ge1$ and $C\rho^aD(T)^\epsilon\le1/2$, suppose
$$D(t)\le C\rho^b e^{-\rho(t-T)}D(T)\quad(t\ge T+3/\rho).$$
Then $D$ is identically zero on some half-line. In the paper $D$ is the tail supremum of the spherical error, $a=s+(d-3)/2$, $b=s+(d+1)/2$.

## Why it works

CHECKED. Until the first zero pick $0<k<\epsilon/a$ and $\rho$ between $D(T)^{-k}$ and twice that value. This meets the smallness condition eventually. Advance by $A(1+\log\rho)/\rho$ with $A\ge\max(3,b,\log(2C))$. The tail halves. Each advance is bounded by a constant times $D(T)^{k/2}$, so their sum converges by a geometric series. At any time beyond the sum monotonicity gives zero.

## Limits

The estimate must hold at every restart with the same constants. The paper obtains it using a weighted inverse and membership in all required weighted spaces in its fast-decay branch. Ordinary exponential decay supplies neither. I checked the iteration only.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, failed as a direct bound on a nonzero positive spectral correlator. Its Laplace transform stays strictly positive at every finite time. Only a remainder known to permit exact extinction could qualify.
