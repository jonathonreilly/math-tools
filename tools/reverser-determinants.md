---
name: Eigenspace determinant cancellation by a reverser
does: Turn a pair of equivariant isometries into maps whose ratio has determinant one on every product eigenspace.
use_when: Local and rational isometries differ by determinant characters obstructing special-unitary approximation.
kind: algebraic
field: Equivariant bilinear forms
status: proved
checked: CHECKED by Codex by hand including self-inverse eigenvalues and coinciding products.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Ambiently-homeomorphic-isolated-hypersurfaces-of-multiplicities-two-and-three-September-24-2026/paper.pdf §5, integral reversers and eigenspace determinant cancellation
found: 2026-12-22
---

## Statement

**PROVED** in the paper's lattice setting. **CHECKED** field version. Over characteristic zero let $T_i$ be finite-order isometries of nondegenerate symmetric bilinear spaces $V_i$ of finite dimension. Assume isometries $C_i$ reverse $T_i$, i.e. $C_i T_i C_i^{-1}=T_i^{-1}$. For two equivariant isometries $R,D:V_1\to V_2$ over a common extension put
$$\widehat A=A\otimes(C_2 A C_1^{-1}),\qquad A=R,D.$$
Both are equivariant for the tensor squares. The ratio $\widehat R^{-1}\widehat D$ has determinant one on **each** eigenspace of $T_1\otimes T_1$ over a splitting field, also after tensoring both maps with identity on any common finite-dimensional finite-order module. Integral maps stay integral where the reversers are integral lattice isomorphisms.

## Why it works

Put $a=R^{-1}D$. The ratio equals $a\otimes C_1 a C_1^{-1}$ without requiring either map to intertwine reversers. The perfect pairing of the $\gamma$ and $\gamma^{-1}$ spaces gives equal dimensions $m_\gamma$ and reciprocal determinants $t_\gamma,t_{\gamma^{-1}}$. On the $\lambda$-space the determinant is
$$\prod_{\gamma\eta=\lambda}t_\gamma^{m_\eta}t_\eta^{-m_\gamma}=1.$$
Swap the two indices. The product includes all ordered pairs, so no sign choice is needed at $\pm1$. Further tensoring takes products of powers of ones.

## Limits

This eliminates a determinant obstruction only. In the manuscript common summands force indefiniteness and remove real eigenvalues before CITED strong approximation. Orientation of the geometric reverser and the final knot classification were not independently checked.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, failed as a decay mechanism. A reverse copy pairs phases but leaves modulus-one scalar modes at modulus one.
- ARGUED (2026-12-22) · Untested. In local-to-global classification of monodromy forms, try it when the special-unitary restriction is the last obstruction. Reject if the stabilizing operation loses the invariant being distinguished.
