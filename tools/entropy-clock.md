---
name: Entropy of a variable-speed product
does: A zero-entropy base scales fibre entropy by the largest invariant mean speed, even with stopped clocks.
use_when: A dynamical subsystem moves only when a continuous observable is positive.
kind: comparison
field: Topological dynamics
status: proved
checked: Clock quantization and both separated-set bounds by Codex (hand check)
source: https://hexagonmath.org/2612.05810v1 §2, Proposition 2.1, pp. 4–5 and §7, p. 16
found: 2026-12-22
---

## Statement

PROVED. Let $\phi,\chi$ be continuous flows on compact metric spaces $Q,Y$, with zero and finite time-one topological entropy respectively. For continuous $V:Q\to[0,1]$ put $\tau_q(t)=\int_0^t V(\phi_s q)ds$ and $\Phi_t(q,y)=(\phi_tq,\chi_{\tau_q(t)}y)$. For every nonempty compact invariant $D\subset Q$,
$$h(\Phi|_{D\times Y})=h(\chi)\max_{\mu\ \phi\text{-invariant on }D}\int V\,d\mu.$$

## Why it works

CHECKED. $M(T)=\max_D\tau_q(T)$ is subadditive. Time averages of maximizers yield an invariant measure realizing the limiting slope. A maximizing clock covers $[0,M(T)]$, giving the lower bound. For an orbit cover at a sufficiently small base scale, compare each clock with its center at times $jL$, quantizing the difference in units $\kappa$. Choose the scale so speeds differ by less than $\kappa/(2L)$. Each code has at most three successors. Equal codes bound clock differences by $2\kappa$ even within a block. A fibre cover through $M(T)$ suffices by uniform continuity. The extra entropy cost $\log(3)/L$ vanishes.

## Limits

Nonnegative speed ensures no backtracking. A positive-entropy base contributes its own complexity. I did not check the separate positive-entropy game construction.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use seen. A topological entropy rate is not a transfer trace.
- Entropy detection in games (2026-12-22) — PROVED application. Stop the fibre on the sink content. A periodic orbit outside it with positive mean speed activates positive entropy on the minimal attractor.
