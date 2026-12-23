---
name: Ordered factorization for conditional mutual information
does: Bound residual quantum information across the entire separating buffer at any temperature.
use_when: Finite local terms generate a graph with distant ends.
kind: decay-and-gaps
field: Quantum statistical mechanics
status: proved
checked: none
source: 2612.29166v1 [Hideaki Nishikawa, Theorem 1 and (7)–(12)](https://arxiv.org/html/2612.29166v1) [2026-12-18 L90–103](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-18-astra63.md#L90-L103)
found: 2026-12-18
---

## Statement

For a finite tensor product of sites of dimension at most $d$, let $H=\sum_Z h_Z$ be self-adjoint local terms with $|Z|\le k$ and $\sum_{Z\ni i}\|h_Z\|\le g$. Join sites in each nonzero term. For a full partition $A,B,C$, inner vertex boundaries and $R=d(A,C)$, the Gibbs state at $\beta>0$ satisfies $I(A:C|B)\le 2K\beta g\min(|\partial A|,|\partial C|)e^{-\pi R/[12K(1+\beta g)]}$ with $K=2kd^k$.

## Why it works

Differentiate the trace of $\rho_{AB}^z\rho_B^{-z}\rho_{BC}^z\rho^{1-z}$. Ordered real-time factors $X_{AB}Y_{BC}$ let the two partial traces cancel the inverse buffer. Integrate the logarithm of the infimum of $\sum\|X\|\|Y\|$.

## Limits

An ordinary remainder norm cannot pay that factorization. Site truncation affects $d$ exponentially in $k$.

## Tried on

- Yang–Mills mass gap (2026-12-18): Failed as unconditional clustering. Three copies of a fair bit have zero conditional cost yet share a bit. Binned bands omit separator data and locality of the transfer logarithm remains open.
