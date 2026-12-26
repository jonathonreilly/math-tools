---
name: Minimum-energy completion of a visible current
does: Upper-bound finite-time current precision by rerouting its hidden response through a resistor network.
use_when: Only some edges of a stationary jump process contribute to an antisymmetric observable.
kind: bound
field: Stochastic thermodynamics
status: proved
checked: CHECKED the stationary perturbation, response and score variance by hand. No numerical estimates used.
source: https://arxiv.org/pdf/2612.39986 §3, (16) and (22), Appendix B.2 pp. 14–15
found: 2026-12-26
---

## Statement

PROVED. In a finite irreducible stationary continuous-time Markov chain with rates $k_{ij}$ and law $\pi$, orient each undirected edge once. Write $t_{ij}=\pi_i k_{ij}+\pi_j k_{ji}>0$, $j_{ij}=\pi_i k_{ij}-\pi_j k_{ji}$. For time $T>0$ let $Q$ be any fixed linear combination of net jump counts on visible edges, with positive variance. Then
$$\frac{2(\mathbb E Q)^2}{T\,\mathrm{Var}(Q)}
 \le 2\min_I\sum_{i<j:\,t_{ij}>0}\frac{I_{ij}^2}{t_{ij}},$$
where the antisymmetric $I$ has zero divergence and equals $j$ on visible edges. The hidden edges are free. They solve the electrical flow problem with prescribed injections and conductances $t_{ij}$. The physical current gives a feasible upper bound on the minimum.

## Why it works

CHECKED. Multiply each directed rate by $1+\theta I_{ij}/t_{ij}$ near zero. The stationary flux difference becomes $j+\theta I$, so the same $\pi$ stays stationary. The derivative of the mean visible count is its original mean. The score is a sum of compensated jump counts with coefficients $I_{ij}/t_{ij}$. Orthogonal jump martingales give score variance $T\sum I^2/t$ (once per pair). Apply Cauchy–Schwarz to its covariance with $Q$. Varying by hidden cycle flows gives zero circulation of the minimizing voltage drops.

## Limits

Traffic includes inaccessible edges. Using the true hidden current can overcharge hidden circulations. A stalled visible current gives zero even if hidden dissipation is large.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Applied directly to reversible lattice sampling, all stationary currents vanish. The resulting zero bound says nothing about physical-time decay. Failed in that form.
