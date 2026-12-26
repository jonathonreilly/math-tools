---
name: Unimodular residue transport at minimal strata
does: Replace an undefined boundary restriction of a birational map by an exact scalar comparison on minimal strata.
use_when: Gluing depends on the product of multipliers along arbitrarily long cycles.
kind: algebraic
field: Birational geometry
status: proved
checked: CHECKED by Codex via equality of value lattices and a ramified countertest
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-indices-for-semi-log-canonical-log-Calabi-Yau-pairs-October-5-2026/build/sections/residues.tex#L25-L241 (fixed-degree and cross-map residue comparisons) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-indices-for-semi-log-canonical-log-Calabi-Yau-pairs-October-5-2026/build/sections/residues.tex#L274-L458 (conductor cycles) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-indices-for-semi-log-canonical-log-Calabi-Yau-pairs-October-5-2026/build/sections/characters.tex#L9-L26 (uniform character input)
found: 2026-12-26
---

## Statement

**PROVED.** Let \((S,\Delta_S),(T,\Delta_T)\) be integral projective complex dlt pairs of equal dimension with rational \(m\)-canonical forms satisfying \(\operatorname{div}\theta_i=-m\Delta_i\), \(m>0\) even. If \(\tau:S\dashrightarrow T\) is birational and \(\tau^*\theta_T=r\theta_S\) for a nonzero scalar \(r\), some minimal strata \(A,A'\) are crepant birational, with induced map \(\psi\) satisfying \(\psi^*\theta_{A'}=r\theta_A\) on their iterated residues. Use the whole variety in the klt case. Stratum boundaries are the adjunction differents.

## Why it works

**PROVED.** Follow a deepest coefficient-one intersection of codimension \(k\) through a common resolution. A crossing blowup containing its generic point uses only boundary parameters, and the exceptional coefficient stays one. The resulting stratum \(Z\) maps to an lc centre of codimension at least \(k\) on the other side. Reversing roles shows the maximum codimensions agree, so both maps are generically finite on \(Z\).

In normal coordinates the target parameters satisfy \(x_i=u_i\prod z_j^{e_{ij}}\) with units \(u_i\). The log Jacobian is a unit and reduces to a block triangular matrix with normal block \(E=(e_{ij})\). Thus \(\det E\ne0\). Give the \(z_j\) positive rationally independent real values \(\alpha_j\). A truncated local expansion has a unique lowest monomial, and any equal-value quotient has residue a ratio of its leading coefficients. The value group is therefore the lattice spanned by the parameters' values and the residue field is the centre's function field. Compute both upstairs and downstairs in the **same** ambient field. Equality gives \(|\det E|=1\) and equality of stratum fields. The extra residue factor is \((\det E)^m=1\).

## Limits

**CHECKED.** For \(x=z^e\) without birationality the lattice index is \(e\) and the pole form gains \(e^m\). Odd \(m\) also retains a permutation sign. The local proof requires the full total transforms to be crossing. I did not check the separate Hodge-rank and product-cover arguments for the uniform character exponent.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No use seen. Exact algebraic residues do not control the weights of nearly singular configurations.
- **PROVED · Semi-log-canonical index problem (2026-12-26).** Within a component, even residues match by CITED projective-line links. Each closed walk on the normalization graph now gives one klt birational character. Kill all such characters by the common exponent in dimensions below the ambient one and rescale along a spanning tree. This costs no power depending on the number of edges and includes loops at nonsplit nodes.
