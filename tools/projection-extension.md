---
name: Intersection penalty for projection gradients
does: Remove nongradient zero modes while keeping a sparse intertwining operator.
use_when: A generator is the sum of noncommuting orthogonal projections.
kind: decay-and-gaps
field: Operator theory
status: proved
checked: Dec 18 scan derived the form and checked product Haar
source: [2026-12-18 L165–181](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-18-astra63.md#L165-L181)
found: 2026-12-18
---

## Statement

For finitely many projections $Q_i$ set $Df=(Q_if)$, $H=D^*D$, $J_{ij}$ the intersection projection. On $\oplus\mathrm{ran}(Q_i)$ define $\langle u,Au\rangle=\|\sum u_i\|^2+\sum_{i<j}\|J_{ij}(u_i-u_j)\|^2$. Then $AD=DH$. Off-diagonal blocks vanish for commuting pairs. If $A\ge\delta I$ then $\mathrm{spec}(H)\subset\{0\}\cup[\delta,\infty)$.

## Why it works

The penalty vanishes on gradients since $J_{ij}Q_i=J_{ij}Q_j$. Each off-diagonal block is $Q_i-J_{ij}$ on the other range. Test on gradients for $H^2\ge\delta H$.

## Limits

$DD^*$ alone kills opposite copies of any shared direction. A small nongradient quotient defeats the chosen extension only.

## Tried on

- Yang–Mills mass gap (2026-12-18): Worked at product Haar with eigenvalue equal to active support size. For conditional link complements at most 18 neighbors remain. Test an invariant overlapping-plaquette trial space for a quotient smaller than lattice spacing squared. No interacting floor is known.
