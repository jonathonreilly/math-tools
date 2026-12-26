---
name: Vanishing transfer in rank-one filtered localization
does: Carry vanishing of a selected ordinary inclusion to the fixed locus using a degree obstruction before localization.
use_when: An equivariant comparison is available only after inverting a positive-degree parameter.
kind: local-to-global
field: Floer theory
status: proved
checked: CHECKED by scan author by reconstructing the module argument and a failure when degrees reverse.
source: https://arxiv.org/pdf/2612.40456v1 §3 Proposition 3.1 and Lemmas 3.3–3.5, pp. 12–13, 17, 21–23
found: 2026-12-26
---

## Statement

PROVED algebraic step. Let $A\subset C$ be finite-dimensional bounded graded cochain complexes over $\mathbb F_2$ with a compatible cochain involution $\sigma$. Use the completed Borel complexes with differential $\partial+u(1+\sigma)$ over $R=\mathbb F_2[[u]]$, $|u|=1$. Suppose ordinary cohomology has total dimension one on each side, in degrees $d$ and $b$ with $d\le b$. Assume that after inverting $u$ the Borel inclusion on cohomology identifies via vertical isomorphisms with a fixed-locus inclusion on ordinary cohomology extended to $\mathbb F_2((u))$. If the original ordinary inclusion induces zero, so does the fixed-locus inclusion.

## Why it works

PROVED. The multiplication-by-$u$ sequence makes the sum of the dimensions of kernel and cokernel on Borel cohomology equal one. Over the power series DVR a free summand costs one and a torsion summand two. Both modules are free of rank one and have homogeneous generators lifting their ordinary classes. The map reduces to zero so its image starts in degree $b+1$. The source generator cannot reach this degree. Localize only now and use faithful field extension.

In the application fold doubled chords, perturb the chosen real point up in action on both sides, and take a common cutoff in the resulting gap. The two inclusions now measure the same point at consecutive doublings.

## Limits

CHECKED. If $d=b+1$, multiplication by $u$ reduces to zero and becomes invertible upon localization. The degree condition cannot simply be dropped from this argument. The common cutoff, regularity and geometric localization (using CITED Seidel–Smith machinery) were not independently verified.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No direct use. Reflection symmetry does not identify a rank-one filtered complex of this type.
- Multiplicity of brake orbits, ARGUED. To extend the paper's successive halving to more degenerate orbits, test the local ranks first. Torsion or a second surviving degree can obstruct the argument.
