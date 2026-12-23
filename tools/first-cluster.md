---
name: First target decomposition with a free complement
does: Avoid a rare-event denominator when bounding disturbance from previously explored clusters.
use_when: A union of possible connections counts the same cluster many times.
kind: comparison
field: Random-cluster theory
status: proved
checked: Dec 18 scan gives the first-hit argument, full incipient limit not checked
source: Hexagon 2612.03932v1 [K. Hübner, Theorem 1 and section 2.2, (8)–(9)](https://hexagonmath.org/pdf/2612.03932v1#page=3) [2026-12-18 L333–344](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-18-astra63.md#L333-L344)
found: 2026-12-18
---

## Statement

In a finite free FK-Ising graph order targets $z_j$, let $p(a)$ be the probability of hitting any from $a$, and $D_j$ the complement of all earlier target clusters. Then $p(a)=\sum_j E[1_{a,z_j\in D_j}G_{D_j}(a,z_j)]$ with free two-point connectivity $G$. Under the resulting mixture normalized by $p(a)>0$, the chance deleted clusters meet a fixed $W$ is at most $\sum_{x\in W}p(x)$.

## Why it works

Closed crossing edges leave a free law. Expose the actual hit cluster first. A deleted site must make a distinct connection in its complement, dominated by free-domain monotonicity.

## Limits

Signs preclude this probability mixture. A boundary interaction remaining after exposure invalidates the free comparison.

## Tried on

- Yang–Mills mass gap (2026-12-18): Open. Test a crossing plaquette. A roughness label need not remove its interaction with the remaining Wilson domain.
