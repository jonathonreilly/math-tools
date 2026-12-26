---
name: Switching determinant coordinates with nonprimitive localizations
does: Preserve a determinant valuation when two dual local conditions exchange a one-dimensional image.
use_when: An integral localization has a large index, and discarding it in one determinant comparison would lose uniformity.
kind: algebraic
field: Selmer complexes
status: proved
checked: Codex checked the two wedge volumes and the fractional-complement case. The existence of the compatible integral duality diagrams is not verified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-pointwise-2-converse-for-elliptic-curves-with-rational-two-torsion-October-7-2026/paper.pdf §5.1, exact determinant switch over a DVR
found: 2026-12-26
---

## Statement

**PROVED** Use this linear algebra form of the switch. Let \(O\) be a discrete valuation ring with field \(K\), \(V=KA\oplus KB\) with dual basis \(A^*,B^*\), and \(F,S\) free unimodular alternating planes over \(O\) identified by a unimodular map \(J:F\to S\). Take \(v\ne0\) in \(F_K\). Suppose the exact sequences over \(K\) are
\[
 0\to KA\xrightarrow{A\mapsto v}F_K\xrightarrow{\delta_F}V^*
 \longrightarrow KA^*\to0,\qquad
 0\to KB\xrightarrow{B\mapsto Jv}S_K\xrightarrow{\delta_S}V^*
 \longrightarrow KB^*\to0,
\]
where final maps are projections, \(\delta_F(x)=e_F\langle x,v\rangle_F B^*\), \(\delta_S(y)=e_S\langle y,Jv\rangle_S A^*\), and \(e_F,e_S\in O^\times\). Require that their determinant identifications take the two chosen integral coordinate lattices to \(D\otimes\det_O F\) and \(D\otimes\det_O S\) for **one** lattice \(D\subset(\det_K V^*)^*\). Then \(A\otimes(A^*)^*\) and \(B\otimes(B^*)^*\) have equal valuations relative to those coordinate lattices. Stars on the last one-dimensional factors denote their dual basis vectors.

## Why it works

**CHECKED** Lift \(B^*\) to \(x\in F_K\), and \(A^*\) to \(y\in S_K\). Both \(v\wedge x\) and \(Jv\wedge y\) have unit volume by the boundary formulas. The tensors become, up to sign, \((A^*\wedge B^*)^*\) times these volumes, so the common lattice contributes the same valuation twice. For \(v=\pi^d e_1\) in a symplectic basis, a lift uses \(\pi^{-d}e_2\) up to a unit. Demanding an integral lift would introduce a spurious loss.

## Limits

One must retain all torsion factors in proving the common lattice assertion. The paper gets it from integral triangles with the same strict complex. Equality of rational dimensions alone says nothing about these lattices. A nonunit in a boundary formula changes the valuation.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no use seen. Opposite boundary conditions need a shared integral determinant normalization. For 2-primary Birch–Swinnerton-Dyer, test whether the local cross-pairing is unimodular before comparing indices.
