---
name: Removing integer flip weights by clique replication
does: Realize an integer-weighted independent-set flip operator in a unit-weight graph with the same top eigenvalue.
use_when: Weights are positive integers of affordable magnitude and only the Perron value is needed.
kind: construction
field: Spectral graph theory
status: proved
checked: Orbit matrix elements and the extra-spectrum counterexample by hand (Codex)
source: https://hexagonmath.org/2612.08068v1 §3, Lemma 3.4, p. 15
found: 2026-12-26
---

## Statement

PROVED. For a finite simple graph with weights $k_v\in\mathbb N_{>0}$, index a matrix by independent sets and give a legal single-site toggle at $v$ entry $k_v$, all other entries zero. Blow up $v$ to a clique of size $k_v^2$, joining neighboring cliques completely. The unit-toggle matrix on the new graph has exactly the same greatest eigenvalue.

## Why it works

CHECKED. A nonnegative maximizing vector survives averaging over the product of clique permutation groups. For an occupied-clique set $I$ the orbit size is $r_I=\prod_{v\in I}k_v^2$. The normalized orbit indicators for $I,I+v$ have matrix element $r_I k_v^2/\sqrt{r_Ir_{I+v}}=k_v$. The invariant block therefore contains the old operator and a maximizer.

## Limits

The cost is quadratic in magnitudes, potentially exponential in bit lengths. No cancellation of nonsymmetric states in a trace. The rounding errors of the preceding simulation are outside this lemma.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Failed for preserving a trace or a gap. One site of weight $k>1$ has spectrum $\{\pm k\}$, the enlarged star adds $k^2-1$ zeros. An analogous truncation to invariant states must price discarded multiplicities.
