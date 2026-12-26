---
name: Pair separation tests for all rank-two flattenings
does: Certifies every bipartite matrix rank from a logarithmic list of tensor cuts.
use_when: Only ordinary flattening ranks up to two matter and all axis dimensions are known.
kind: local-to-global
field: Tensor algebra
status: proved
checked: CHECKED by Codex via a rank-one slice argument, the two-dimensional pivot identity and the two witness ranks.
source: https://hexagonmath.org/2612.08203v2, §§1–6, Universal tests, Combining two cuts and Generating all cuts
found: 2026-12-26
---

## Statement

PROVED. Work over any field with $d\ge4$ axes, dimensions $n_i\ge2$. A cut flattens a tensor into a matrix with row multi-index on one side and column multi-index on the other. A list has the property that for **every** tensor, rank at most two on the list implies rank at most two everywhere, exactly when

1. for every two disjoint pairs some listed cut separates both pairs internally,
2. for every distinct $i,j,k$ with $n_i\ge3$ some listed cut separates $i$ from both $j,k$.

CHECKED existence with $O(\log d)$ cuts by a union bound. Each requirement fails with probability $3/4$ on one independent fair cut and there are fewer than $2d^4$ requirements.

## Why it works

Necessity uses two independent identity pairs (rank four when both split) and the three terms with indices $000,110,201$ on $i,j,k$ (rank three exactly when $i$ is isolated), padded by fixed factors. Remove rank-one axes. Rank-one cuts of a nonzero tensor split it as a product, and are closed under intersections. Thus each active axis has an inseparable partner. A rank-one cut separating active axes would let a listed test split two partner pairs in distinct factors, giving rank at least four.

For crossing good cuts $AB,BC$ view $X_{bc}$ as matrices on $A,D$ in a space of dimension at most two. CHECKED a separated contraction $M=\sum s_b t_c X_{bc}$ has rank two. Otherwise all nonzero slices have rank one. Two spanning slices must have independent left and independent right directions or one block is inactive. Thus each nonzero slice is of one of those two types. Opposite types cannot share a row or column of the grid, and a rectangle containing both on its diagonal has zero off-diagonal slices. Summing on that rectangle contradicts the assumption.

Use a nonsingular minor $N=M_{I,J}$ and $g(X,Y)=X_{:,J}N^{-1}Y_{I,:}$. The $AB$ bound gives $X_{bc}=g(\sum_{c'} t_{c'} X_{bc'},\sum_{b'} s_{b'} X_{b'c})$. The two contracted families span by the $B,C$ lower bounds. Thus $M$ is a two-sided identity on the slice space. In dimension two this implies symmetry by expanding in a basis containing $M$. Swapping arguments gives the remaining paired cut. Single-block ranks also follow from the factors. Boolean operations on crossing cuts now supply any four prescribed labels $1100$ by comparing two separating tests, then intersections give pairs and anchored unions give all cuts. With three active axes use condition 2 directly.

## Limits

This is exact matrix rank. The theorem says nothing about approximation or tensor rank. I did not check the optimal small lists or run the authors’ formalization.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED as a falsifier only. Test a proposed two-channel block description on a split with three independent representation channels. One nonzero third minor kills it. There is no evidence that an exact rank-two Ansatz holds for the Wilson measure.
