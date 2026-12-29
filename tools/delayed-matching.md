---
name: Hall matching from a first-return transfer matrix
does: Turns individually routed generators with different exit times into a simultaneous perfect matching.
use_when: An invertible linear update stores part of a vector internally and the observed returns obey incidence constraints.
kind: local-to-global
field: Tensor restriction and linear systems
status: proved
checked: CHECKED by Codex — Schur complement and dimension count by hand
source: https://hexagonmath.org/2612.09706v1 §§5, 7, First exit and transfer lemma
found: 2026-12-28
---

## Statement

PROVED in the product-pencil proof. CHECKED abstraction. Let $G=\left(\begin{smallmatrix}A&B\\ C&D\end{smallmatrix}\right)$ be invertible on a finite-dimensional $H\oplus Z$ over any field. Inside $Z$ take two families of $n$ subspaces $U_i,V_j$, all of the same positive dimension, each family internally a direct sum. Specify allowed neighbors $N(i)$. For a spanning set of each $U_i$, assume every output
$$Du,\ CBu,\ CABu,\ CA^2Bu,\ldots$$
belongs to $\sum_{j\in N(i)}V_j$. Then the graph admits a perfect matching. It suffices to test the first $1+\dim H$ outputs.

## Why it works

CHECKED. Over the field of rational functions form $T(t)=D+tC(I-tA)^{-1}B$. It is invertible by eliminating $A-t^{-1}I$ in $G-t^{-1}\operatorname{diag}(I,0)$. The full determinant has nonzero constant term in $t^{-1}$. The output list is the power series of $T(t)u$. Cayley–Hamilton gives the finite test. Projection modulo the allowed sum vanishes as a rational function. For any input subset its dimension cannot decrease, giving Hall after dividing by the common dimension. In the paper each minimum-rank generator has just one nonzero return, possibly at a different power for every generator.

## Limits

First hit alone does not suffice if there is later leakage. Equal dimensions can be replaced by capacities but then the conclusion is a dimension inequality. The pencil construction supplying these exact support restrictions was not audited in full.

## Tried on

- Yang–Mills (2026-12-28). ARGUED — Open for testing a proposed exact routing of boundary sectors. Count dimensions in any subset of equal-multiplicity sectors and check the second return first. A matching alone gives no contraction.
