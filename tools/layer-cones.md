---
name: Splitting the chains of interchangeable variables
does: Compute a layered complex as a direct sum of mapping cones of adjacent inclusions with binomial multiplicities.
use_when: The allowed outside faces depend on a chosen subset of internal positions only through its size.
kind: local-to-global
field: Topological combinatorics
status: proved
checked: Codex checked the basis change, degree shifts and empty-face cases
source: https://hexagonmath.org/2612.05897v1 §6, splitting the orbit chains
found: 2026-12-22
---

## Statement

PROVED. Over $\mathbb F_2$ take $h\ge1$ distinguished vertices and a decreasing sequence of finite simplicial complexes $X_0\supseteq\cdots\supseteq X_h$ on disjoint-from-internal outside vertices. Allow the void complex. Form $D$ of pairs $(S,\sigma)$ with $S\subseteq[h]$, $\sigma\in X_{|S|}$. Use augmented chains graded by cardinality (empty face in degree zero when present, void complex has zero chains). For $f_j:C(X_{j+1})\to C(X_j)$ inclusion,
\[
 C(D)\simeq\bigoplus_{j=0}^{h-1}
  \mathrm{Cone}(f_j)[j]^{\oplus{h-1\choose j}}.
\]
Here $C[j]_d=C_{d-j}$ and the cone has degree-$d$ part $C_d(X_j)\oplus C_{d-1}(X_{j+1})$ with differential $(x,y)\mapsto(\partial x+f_j y,\partial y)$. Thus acyclicity is equivalent to all adjacent homology maps being isomorphisms.

## Why it works

CHECKED. Identify $j$-subsets with basis wedges of $\mathbb F_2^h$. The internal boundary is contraction with the all-ones functional followed by inclusion. In the basis $v=e_1$, $w_i=e_i+e_1$ for $i>1$, it sends $v\wedge w_T$ to $w_T$ and kills $w_T$. Pairing these monomials proves the formula even for missing layers. For $h=1$ and only the empty face at level zero the cone retains its degree-zero class.

## Limits

Averaging a differential over subsets is insufficient. The full outside complexes and inclusion maps must agree. The paper uses binary-tree automorphisms and a mod-two fixed-complex comparison to reach this setting. I did not audit all graph-property extensions.

## Tried on

- Yang–Mills (2026-12-22). ARGUED · No direct estimate. A mod-two complex of centre defects could qualify only if the outside choices ignore the locations of the internal defects. A single attachment depending on position breaks that symmetry.
- Kahn–Saks–Sturtevant evasiveness conjecture (2026-12-22). ARGUED · Open beyond the homomorphism-increasing setting. Look for an orbit block with unequal homology at adjacent levels.
