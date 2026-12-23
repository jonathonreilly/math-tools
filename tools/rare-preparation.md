---
name: One-sided spectral factor for rare local preparations
does: Convert a rare local transition into a lower density of low-energy states.
use_when: A supported phase supplies local observations repeatable in many commuting cells.
kind: counting
field: Mathematical physics
status: conditional
checked: none
source: [Rare cells](https://github.com/nazeeh111/yang-mills-existence-mass-gap/blob/2b6a78ae7c14ed9453af5314aa8ee58ddef250be/paper/rare-cells.tex) [weighted cells](https://github.com/nazeeh111/yang-mills-existence-mass-gap/blob/2b6a78ae7c14ed9453af5314aa8ee58ddef250be/paper/weighted-cells.tex) [outer cells](https://github.com/nazeeh111/yang-mills-existence-mass-gap/blob/2b6a78ae7c14ed9453af5314aa8ee58ddef250be/paper/outer-cells.tex) §§1–2, main theorem [2026-12-19 L466](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-19-astra63.md#L466)
found: 2026-12-19
---

## Statement

Use periodic Wilson transfers for a compact connected matrix group in a faithful unitary representation, fixed coupling across traces at each even side $P$ and mesh $h$ with integral reciprocal, ground energy subtracted. Assume at fixed $P$ joint energy-momentum basis energies converge in $[0,\infty]$ and every positive-time trace converges to the finite trace $W_P(t)$ on finite limiting energies, $\log W_P(P/2)=O(P^3)$. In a matched vacuum phase let a local contraction satisfy $\|1_{[s/2,s)}(H)C\Omega\|^2\ge e^{-A}$, $0<s\le1,A\ge1$. Assume disjoint even cells of side $\ell\asymp A/s$ with sufficiently large fixed margins admit translated or antiunitarily reflected copies with commuting time-orbit algebras across cells for $|t|\le C_*A/s$ covering the preparation. For each fixed positive contraction $F$ formed by finite word operations and bounded time integrals in one cell with vacuum mean $\ge e^{-B}$, $B\ge1$, and each $0<\gamma\le1$, require $n\in[\gamma P^3/(8\ell^3),\gamma P^3/\ell^3]$ copies with product mean $\ge e^{-2Bn}$ in the normalized period-$P$ Gibbs state for large $P$. Then for every $D\ge A$ the iterated lower limit (mesh first, volume second) of $P^{-3}\log\operatorname{rank}1_{[0,C_0s^4P^3/D^3)}(H_h)$ is at least $c_0 s^3/D^3$ for fixed positive constants depending on margins.

## Why it works

Prepare $\delta I+R^*R$ by a right spectral factor instead of its positive square root. Put the local time orbit on an arc, return to the floor before the opposite arc and normalize there. The one-sided frequencies and separated logarithmic derivative control commutator error. The preceding cell and time-average versions require scales of order $A^2\log(2+A)$ and $A\log(2+A)$.

## Limits

The phase repetition estimate is substantive. A zero-momentum count needs extra momentum hypotheses. A single projection at fixed cutoff does not imply the conclusion.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. This is a lower count under a signal assumption. The available heat trace density upper estimate of order $t^{-1/24}$ is too weak for a contradiction.
