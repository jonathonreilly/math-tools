---
name: Transverse tails from a deterministic tent shift
does: Controls the displacement of an optimal path by a one-point score tail without knowing the fluctuation exponent.
use_when: A shear preserves the environment law and a quadratic path cost pays explicitly for displacement from the chord.
kind: concentration
field: Random variational problems
status: claimed
checked: Codex checked the two changes of variables, the kinetic cross term and a sharper union bound. No check of the full KPZ convergence claim.
source: https://raw.githubusercontent.com/nitromannitol/KPZ-universality/main/burgers/paper.pdf §5.2 Lemma 5.5, formula (5.1)
found: 2026-12-22
---

## Statement

PROVED in an explicitly unverified manuscript. In a unit intensity space-time Poisson process on $\mathbb R^2$ maximize the number of visited points minus $\frac12\int|\dot\pi|^2$ over absolutely continuous paths with fixed endpoints $(s,x),(s+T,y)$, $T>0$. Assume finite measurable maxima and a measurable maximizing path $\gamma$ as in the paper. Let $P_T$ be the maximum from $(0,0)$ to $(T,0)$. For deterministic $s\le\alpha<c<\beta\le s+T$, let $D$ be $\gamma(c)$ minus its chord value from $\alpha$ to $\beta$ and $\zeta=(c-\alpha)^{-1}+(\beta-c)^{-1}$. For all $d>0$ and real $m$,
\[
 \Pr(|D|\ge d)\le 3\Pr(|P_T-m|\ge \zeta d^2/4).
\]

## Why it works

CHECKED. Let $\chi$ vanish outside the interval, be linear on either side of $c$, and equal $d$ at $c$. Translate the entire environment and the path by either $+\chi$ or $-\chi$. Each translation preserves area and hence the Poisson law and leaves the visit count unchanged. Direct integration gives $\int\dot\gamma\dot\chi=d\zeta D$ and $\int\dot\chi^2=\zeta d^2$. If $|D|\ge d$, one of the translated optima is at least $\zeta d^2/2$ above the original. The three optima have common law $P_T-(y-x)^2/(2T)$ by the linear shear. Split at the corresponding shifted $m$. One lower tail and two upper tails at distance $\zeta d^2/4$ suffice. In fact this gives 2 in place of 3, since the two tails of $P_T$ are disjoint.

## Limits

The two maps must be fixed before observing the process. Selecting a random height that straightens the realized path does not preserve the law. The comparison gives no concentration estimate on $P_T$ by itself.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED try two deterministic opposite twists in a slab and compare the action gain with the cost of their law changes. A single plaquette already shows that Haar invariance need not preserve the Gibbs weight. No transfer proved.
- KPZ universality (2026-12-22) — ARGUED try analogous shears for a different forcing. Check joint stationarity under a time-dependent shear, stronger than translation invariance.
