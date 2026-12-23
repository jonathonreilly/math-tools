---
name: Loop parity inside a random enclosing interface
does: Recover boundary influence exponents from a whole-plane nesting law.
use_when: A fixed-domain scaling limit is unavailable but enclosing loops separate the inside.
kind: decay-and-gaps
field: Planar probability
status: proved
checked: none
source: [arXiv 2612.12312](https://arxiv.org/abs/2612.12312) Thm 1.1 and §2, [2026-12-09 L23–27](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-09-luna.md#L23-L27)
found: 2026-12-09
---

## Statement

For square-lattice FK weights $p^{o}(1-p)^{|E|-o}q^{\#clusters}$, $1<q<4$, $p=\sqrt q/(1+\sqrt q)$, take the wired minus free probability of a left-right crossing of $[-r,r]^2$ inside $[-R,R]^2$. As $R/r\to\infty$ this difference is $(r/R)^{3\kappa/8-1+o(1)}$ uniformly for $r\ge1$, $\kappa=4\pi/\arccos(-\sqrt q/2)$.

## Why it works

Condition on a macroscopic enclosing interface, use self-duality to expose the nesting parity difference, then bracket the random domain by boxes via boundary monotonicity.

## Limits

Planarity, criticality and the loop scaling input matter. This gives polynomial influence.

## Tried on

- Yang–Mills mass gap (2026-12-09): Open. Test for an order-preserving random-domain comparison before invoking center parity. Four-dimensional Wilson fields lack this planar nesting argument.
