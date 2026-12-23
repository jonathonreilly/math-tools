---
name: Adjacent-edge pairing for hard-core hopping
does: Give an extensive spectral penalty for constrained hopping even on a cluster with little boundary.
use_when: A single allowed swap can have norm one but adjacent swaps compete.
kind: bound
field: Quantum Markov semigroups
status: proved
checked: CHECKED by Codex — diagonalized the three-site blocks and checked the edge partition on a rooted tree.
source: https://hexagonmath.org/2612.05725v1 — §2, Product formula and Hopping inside a component
found: 2026-12-22
---

## Statement

PROVED. Let $G$ be a finite connected simple graph with $m\ge1$ edges. On bit configurations let $S_b$ flip both ends of $b$, $h_b$ indicate unequal ends. On counting $\ell^2$, $A=\sum_b h_bS_b$ satisfies
$$\|A\|\le\sqrt2\lfloor m/2\rfloor+(m\bmod2),\qquad
m-\lambda_{\max}(A)\ge(2-\sqrt2)\lfloor m/2\rfloor.$$
For arbitrary signs in the sum the absolute heat kernel is dominated entrywise by the unsigned one, giving a bound $2^{|V|/2}e^{-t(2-\sqrt2)\lfloor m/2\rfloor}$ on the sup norm of the signed semigroup shifted by $-mI$ applied to the constant one, $t\ge0$.

## Why it works

Assign nontree edges to either endpoint. Traverse a rooted spanning tree from the leaves. Pair the assigned and passed edges at a vertex. If odd, use its parent edge for the last pair. Otherwise pass the parent edge upwards. At most one edge survives at the root. CHECKED. Two incident terms vanish at zero and full occupation, and on each other three-site sector give the adjacency of a three-vertex path, of norm $\sqrt2$. Sum the pair norms. Entrywise domination follows from the exponential series.

## Limits

The shift and hard-core condition are essential. The single-edge case yields no saving. I did not check the complete Peierls sum or matching lower cutoff.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. Untested. In a representation basis try pairing neighboring plaquette moves after the vacuum is removed. If a common near-maximizer remains at large $\beta$, the local saving vanishes. The channel time in this paper has no automatic physical interpretation.
