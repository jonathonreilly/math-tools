---
name: Two antisymmetrizations on perfect matchings
does: Bound nonconstant eigenvalues using an elementary quadratic multiplicity guarantee.
use_when: A kernel on pairings commutes with all point permutations and the trace of its square is cheap.
kind: bound
field: Algebraic combinatorics
status: proved
checked: CHECKED by Codex. Rebuilt the two sign projections and counted the orthogonal characters.
source: https://hexagonmath.org/2612.09667v1 §4, Hamiltonian pairs and circles, kernel lemma.
found: 2026-12-28
---

## Statement

PROVED. On uniform perfect matchings of $2n$ labelled points, $n\ge2$, any nonzero permutation-invariant subspace of mean-zero functions has dimension at least $\binom n2$. Thus a symmetric equivariant operator $R$ with $R1=1$ satisfies
$\|R|_{1^\perp}\|^2\le(\operatorname{Tr}R^2-1)/\binom n2$.
For a regular symmetric relation of density $p>0$, normalized to average over neighbors, the numerator is $1/p-1$.

## Why it works

CHECKED. Choose a transposition $(ab)$ moving some $f$, then $g=(1-(ab))f$. At a matching $B$ with $g(B)\ne0$, $a,b$ have distinct outside partners $x,y$. On $B$, $(xy)$ acts like $(ab)$, so $(1-(xy))g$ doubles the value and is odd in both swaps. Symmetrize on each leftover edge of $B$, again doubling there. Conjugating permutes the $n$ disjoint swaps at will. Different pairs of minus signs are orthogonal. Apply this inside each eigenspace, subtracting the one constant square from the trace.

## Limits

ARGUED. Full point symmetry matters. Permuting only pairs need not move an arbitrary nonconstant vector in the required way. The trace bound gives no useful contraction when $1/p$ is too large. I did not verify the subsequent enumeration of Hamilton cycles.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, failed for the full trace. Spatial translations and cubic symmetries leave scalar excitations invariant. A mean-zero invariant character sum already defeats the multiplicity argument.
