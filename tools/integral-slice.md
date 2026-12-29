---
name: Integral orbit finiteness from a saturated tangent and a fixed slice
does: Obtain finitely many integral orbits without assuming a smooth parameter scheme or finite residue field.
use_when: The group is smooth and its differential spans the integral tangent even though special-fiber tangents can jump.
kind: rigidity
field: Integral representation theory
status: proved
checked: Codex checked the unit minor, slice argument and cancellation in the grading tangent.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Integral-Donovan-Finiteness-over-Witt-Vectors-September-25-2026/main.pdf §3 integral orbit finiteness and gradings of a fixed order
found: 2026-12-28
---

## Statement

**PROVED.** Let \(\mathcal O=W(\overline{\mathbb F}_p)\), \(K\) its fraction field, \(k\) its residue field. Let a smooth affine finite-type group scheme \(J/\mathcal O\) act on an affine finite-type scheme \(V/\mathcal O\). The sections \(x\in V(\mathcal O)\) for which \(\operatorname{Lie}(J)\to T_x V\) is onto over \(\mathcal O\) occupy finitely many \(J(\mathcal O)\)-orbits. The tangent here uses dual numbers over \(\mathcal O\).

In particular, for a fixed finite free unital \(\mathcal O\)-algebra \(A\) with every \(\mathcal O\)-derivation inner and any fixed finite group \(H\), its decompositions \(A=\bigoplus_{g\in H}A_g\), \(1\in A_1,\ A_gA_h\subseteq A_{gh}\), fall into finitely many inner-conjugacy classes with labels preserved.

## Why it works

In affine coordinates the Jacobian kernel is saturated. If its rank is \(u\), surjectivity gives an orbit minor of size \(u\) which is a unit. The generic point of the section is on components of dimension at most \(u\). Take the reduced horizontal closure of all such components. **CITED** the dimension bound over a valuation ring puts its special fibre in dimension at most \(u\). Smooth lifting of group elements puts the reduced orbit there. The minor forces dimension at least \(u\), so each such orbit contains a dense open in a component. There are finitely many.

Fix a residue representative and fix lifts of the \(u\) coordinates of a surviving minor. Hensel lifting on the acting group moves every section reducing there to that same coordinate slice. On its generic fibre the slice tangent at each resulting point is zero. These isolated points are finite in number, and each determines at most one section.

**CHECKED — grading application.** Use orthogonal idempotent projections summing to the identity as coordinates. A first-order variation of the summands is the graph of an off-diagonal \(\delta\). For \(x\in A_g,y\in A_h\) the defect \(\delta(xy)-\delta(x)y-x\delta(y)\) lies in \(A_{gh}\) by linearized multiplication. Each term has zero component there by group cancellation and off-diagonality. Thus \(\delta\) is a derivation. Conjugation by \(1+\varepsilon a\) supplies every inner derivation. The unit group is open in affine space and smooth. No division by \(|H|\) occurs.

## Limits

Surjectivity after inverting \(p\) does not supply the unit minor. Fix the total algebra. For odd \(p\), the based cyclic crossed algebras \(\mathcal O[t]/(t^p-a)\) with \(a\) a unit can already vary through infinitely many unit classes modulo \(p\)th powers at fixed degree-zero algebra. I did not rebuild the dimension theorem or Hensel theory.

## Tried on

- **Yang–Mills (2026-12-28), no direct use.** Finiteness of orbits at fixed dimension does not bound the least singular value along growing lattices. Check the rank and inverse cost along flat connections first.
