---
name: History-preserving choice by a face move and a tree circulation
does: Make each compatible next choice an automorphism orbit while leaving earlier choices fixed.
use_when: Vector coordinates are shared around faces and a scalar with a bilinear correction obeys a divergence constraint.
kind: construction
field: Descriptive complexity
status: proved
checked: CHECKED by Codex for the skew correction, fixed prefix and residual divergence criterion. The syntactic expansion and polynomial resource counts were not audited.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Witnessed-symmetric-choice-is-strictly-stronger-than-choiceless-polynomial-time-with-counting-September-24-2026/paper.pdf §§3–5, grid action, choice guard and transport (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Witnessed-symmetric-choice-is-strictly-stronger-than-choiceless-polynomial-time-with-counting-September-24-2026/build/sections/04-grid-behavior.tex#L106-L250)
found: 2026-12-28
---

## Statement

PROVED. On the positively oriented open three-dimensional grid of side $L\ge2$ over $\mathbb F_3$, write $c^f$ for the oriented boundary of a unit square and $\omega$ for the two-dimensional determinant. An edge state is $(u,z)$ with $u_f\in\mathbb F_3^2$ for each incident face and scalar $z$. Vertex states consist of incident states agreeing on each shared face vector and having signed scalar divergence $b_v$. Use the structure of edge and vertex states with sorts, equivalence by edge or vertex, incidence to the selected states, and the three binary relations recording on the same edge the value
$$ z'-z-\tfrac12\sum_{f\ni e} c^f_e\omega(u_f,u'_f).$$

Fix any spanning tree and any ordering of the edges outside it. After selecting compatible states on a prefix (equal vectors at every shared face), the candidates on the next edge consistent with those vectors form a nonempty transitive set under block-preserving automorphisms fixing the prefix pointwise. Every completed prefix of all non-tree edges extends to a full solution exactly when $\sum_v b_v=0$.

## Why it works

CHECKED. To send one candidate to another first add their vector difference $a_f$ on all sides of each affected face. Shift each scalar at edge $h$ by $\tfrac12\sum_f c^f_h\omega(a_f,u_f)$. The extra mixed terms in the binary relation cancel by skew symmetry. Divergence is unchanged since $\partial c^f=0$ and incident vectors coincide. Changed faces avoid all selected edges. Correct the **remaining** scalar difference by that multiple of the circulation on the current edge and its tree return path. This avoids the entire previous prefix. Residual tree divergence has a solution by successively removing leaves exactly when its total is zero.

PROVED application. Enumerate bounded-support local permutations and tree-cycle corrections. Filter composites by the actual automorphism and history tests. Allow real choice only on a nonempty candidate set with transport for every ordered pair. Otherwise offer a single pure empty set that changes nothing. This guard also works off the intended class. A terminal tree test checks compatibility.

## Limits

Arbitrary choices on tree edges could block the correction path. The input vocabulary omits the coordinates used in this explanation. The paper separately recovers the required comparisons from the relational structure. The existence of a group action alone would not give legal witness terms.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED · failed directly. A circulation changing link states generally changes a plaquette holonomy. Check a plaquette sharing one edge with the return cycle. Divergence preservation alone cannot preserve its Wilson weight.
- A logic for polynomial time (2026-12-28) · ARGUED · untested beyond the grid. Look for a polynomially enumerable family of corrections fixing every previous individual choice.
