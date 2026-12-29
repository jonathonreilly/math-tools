---
name: Two sources cost at most twice one source
does: From reflection positivity in space and a trace formula in time, to an upper bound on the energy of a pair of sources by twice the energy of one, at every distance.
use_when: A pair energy is wanted from a one-body energy, or one needs that an interaction between mirror sources is attractive, without an expansion.
kind: comparison
field: Lattice gauge theory
status: proved
checked: The proof was read line by line by Claude Opus 5.6.
source: https://zenodo.org/records/25744995 (Theorem 2.1)
found: 2026-12-29
---

## Statement

Let $P_x$ be the trace of the holonomy of a static source at $x$ around a time circle of length $\tau$, with mirror image $\theta P_x=P_y$. If the measure is reflection positive for $\theta$, then $\langle P_xP_y\rangle\ge\langle P_x\rangle^2$. If also $\langle P_x\rangle=c\operatorname{Tr}_{x}T^\tau/\operatorname{Tr}T^\tau$ and $\langle P_xP_y\rangle=c^2\operatorname{Tr}_{xy}T^\tau/\operatorname{Tr}T^\tau$ with $T$ positive and of trace class, then as $\tau\to\infty$ the lowest energies satisfy $V(x,y)\le2E(x)$.

## Why it works

Cauchy-Schwarz for the reflected form against the constant 1 gives the first inequality at each $\tau$. The traces grow like the largest eigenvalue to the power $\tau$, up to factors that do not depend on the exponent, so logarithms divided by $\tau$ give the energies.

## Limits

The inequality says nothing on how fast $V(x,y)$ tends to $2E(x)$. That speed is what a gap would control: exponential with a gap, a power if a massless field couples to the sources. A massless field need not couple to them, so the speed is not a complete test for a gap.

## Tried on

- Yang-Mills mass gap (2026-12-29): holds in every dimension and at every coupling, with or without a gap. Outcome: no use found; the pair of stress tensors is the better probe, because a massless state must couple to it.
