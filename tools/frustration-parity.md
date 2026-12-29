---
name: Frustration penalty by complementary Poisson parities
does: Bound a signed heat kernel by an unsigned one with a multiplicative loss per disjoint frustrated square.
use_when: The path expansion has commuting bit flips and additive diagonal holding weights.
kind: bound
field: Quantum Ising models
status: proved
checked: CHECKED by Codex — checked the endpoint parity system, parity ratio and time subdivision.
source: https://hexagonmath.org/2612.05715v1 — §4, Cost of frustration
found: 2026-12-22
---

## Statement

PROVED. On a finite square lattice with free or periodic bonds take $H_J=-\sum_{xy}J_{xy}Z_x Z_y-\Gamma\sum_x X_x$ with Pauli matrices and $J_e=\pm1$. Suppose $k$ vertex-disjoint unit squares have sign product $-1$. For $0\le T\le T_*$, $0\le\Gamma\le G$, write $F_J=-T\log\operatorname{Tr}e^{-H_J/T}$ with minimum eigenvalue at zero, and $F_+$ for all positive bonds. Set $s=(1+G+T_*)^{-1}$, $r=e^{-16Gs}\tanh^4 s$, $\rho=(1-r)/(1+r)$. Then $F_J-F_+\ge k(-\log\rho)/(2s)$.

## Why it works

Exchange $X,Z$ by Hadamard conjugation. Independent rate-one edge clocks flip both ends, with the product of bond signs over rings and the positive exponential of integrated diagonal field. Condition on all clocks outside the chosen perimeters. CHECKED. Within each square endpoint equations have zero or two solutions for edge parities, related by complement. Their signs differ. Over $u\in[s,2s]$ the smaller positive mass divided by the larger is at least $e^{-8Gu}\tanh^4 u\ge r$ because odd/even Poisson odds equal $\tanh u$. Vertex disjointness factors the conditional differences. Absolute kernel entries are at most $\rho^k$ times unsigned entries. Divide $1/T$ into $\lfloor1/(sT)\rfloor$ equal pieces, multiply, trace, then take $T\downarrow0$.

## Limits

An extra diagonal interaction coupling two squares can defeat the product. The variance lower bounds using these squares were not checked.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. Untested. Pair center-related lifts in a twisted transfer kernel. Test the smaller-to-larger conditional mass on a flat plaquette. A bare sign flip has ratio $e^{-2\beta}$ there, so a uniform single-plaquette comparison fails. A collective operation would need a new bound.
- Yang-Mills mass gap (2026-12-29), row 2756, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, one trial. Recorded ordered insertions by arbitrary transitive permutations and bounded their mean-zero energy. Outcome: PROVED (46)–(47). Complementary probabilities of signed Wilson words are unavailable. The common state mean is exactly the unresolved covariance divided by the number of states. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-chains.md).
