---
name: Signed chessboard inequalities by synchronizing reflection folds
does: Obtain a multiplicative bound for arbitrary signed inputs from positive cuts and a finite sequence of folds that sends all slots to one.
use_when: The geometry has permutation slots instead of a rectangular grid and diagonal forms may have a null space.
kind: comparison
field: Reflection positivity and additive combinatorics
status: proved
checked: Codex checked composition order, a pairwise synchronization test and a four-slot obstruction.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-power-saving-for-square-difference-free-sets-September-24-2026/paper.pdf (§4, signed Hölder and the seminorm) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-power-saving-for-square-difference-free-sets-September-24-2026/build/sections/functional.tex#L43-L233
found: 2026-12-28
---

## Statement

PROVED for permutation words, following the chessboard method. CHECKED general criterion. Let a finite probability law on \(X^V\) have finite alphabet \(X\), \(d=|V|\ge2\). For a nonempty family of cuts \(V=V_+\sqcup V_-\), each with an involution exchanging the sides, require that the probability matrix between the two half-assignments, identifying their coordinates by the involution, be symmetric positive semidefinite. Let either fold fix one side and reflect the other onto it. Assume some finite composition of allowed folds is constant on \(V\).

For real functions on \(X\), let \(\Lambda((g_v))=E\prod_v g_v(X_v)\) and \(Z(g)=\Lambda((g)_v)\). Then
\[
 Z(g)\ge0,\qquad |\Lambda((g_v))|\le\prod_v Z(g_v)^{1/d}.
\]
Also \(Z^{1/d}\) is a seminorm dominating the absolute value of every single-slot mean. Averaging over simultaneous alphabet symmetries contracts this seminorm.

## Why it works

A cut gives \(|\Lambda(a)|^2\le\Lambda(a\circ\phi_+)\Lambda(a\circ\phi_-)\) for an assignment \(a\) of functions. Both factors are nonnegative quadratic forms. Among **all** assignments from a fixed finite list, including repetitions, maximize the absolute value. Both folds preserve this maximum. Pull back by a constant composition, applying the factors in reverse order. Thus the maximum is the largest diagonal value. Use the list \(g_v/(Z(g_v)+\epsilon)^{1/d}\) and let \(\epsilon\) decrease to zero. Multilinear expansion gives the triangle inequality, and \(d\) is even. Fill the other slots by ones for the mean bound.

PROVED realization. On \((\mathfrak S_h)^b,\ h\ge2,\ b\ge1\), swapping adjacent **symbol names** in a word exchanges their positions. Folding toward the earlier smaller name compares adjacent entries of the inverse permutation. In each block repeat a left-to-right sweep \(h-1\) times. A largest unsorted entry reaches its final place per sweep. This gives \(b(h-1)^2\) folds with constant composition. The square paper uses \(h=24,\ b=161\) and [marked-reflections](marked-reflections.md) supplies the positive cut matrices, which survive tensor products.

CHECKED alternative. It suffices that every pair of slots can be merged by some word in the folds. Start from the full image, merge two of its members, and repeat. Image cardinality strictly decreases. To test this, start from diagonal pairs and propagate backwards under the available maps on ordered pairs.

## Limits

CHECKED. With four slots let the only cut match \(1,3\) to \(2,4\) respectively. Put \((X_1,X_2,X_3,X_4)=(Y,Y,1-Y,1-Y)\) for a fair bit \(Y\). The cut matrix is diagonal. No word merges the two pairs. Testing the first two slots for zero and the last two for one gives \(1/2\) while both diagonal tests vanish. Even exact positivity on an incomplete family can fail.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, untested for a replicated slab comparison. Enumerate the folds preserving the boundary identifications of the proposed observable. Stop this proof if some pair cannot merge or if the folded diagonal retains a full seam cost. The signed inequality itself supplies no contraction.
- Norming graph problems (2026-12-28) — ARGUED, test whether edge reflections admit the pairwise merging condition and whether the associated integration really produces positive cut matrices. A common orbit alone does not verify either requirement.
