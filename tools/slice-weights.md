---
name: Forcing oscillator excitation by stabilizer weights
does: Excludes the bottom transverse oscillator levels along a flat valley and gives compact resolvent in selected symmetry sectors.
use_when: The stabilizer of a nonzero longitudinal vector can carry only small weights at low oscillator energy.
kind: decay-and-gaps
field: Spectral theory of matrix models
status: proved
checked: CHECKED by Codex for the oscillator factor, degree comparison, color averaging and nonzero raising polynomial. Branching and fermion representation construction not rederived.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Positive-eigenvalues-of-the-relative-SU-2-BFSS-Hamiltonian-October-5-2026/positive-eigenvalues-relative-su2-bfss.pdf §§2–4, transverse slices and physical sectors
found: 2026-12-28
---

## Statement

PROVED. In \(L^2((\mathbb R^9)^3;F)\), \(F\) finite dimensional with unitary \(\mathrm{Spin}(9)\) action, take the closed semibounded form from a rotation-invariant smooth compactly supported core with
\[
 q(\psi)=\tfrac12\|\nabla\psi\|^2+
 \int\langle\psi,(\textstyle\sum_{a<b}|x^a\wedge x^b|^2+W(x))\psi\rangle,\qquad W=W^*\ge-C|x|I .
\]
Assume rotation invariance of the form and that smooth projected vectors are a core in each sector. An additional commuting gauge restriction is allowed with the same core property. Bound the first coordinates of all stabilizer \(\mathrm{Spin}(8)\) weights of \(F\) by \(M\) in orthogonal weight coordinates. For an integer \(m\ge0\), in a highest weight sector \(\lambda_1\ge\lambda_2\ge\lambda_3\ge\lambda_4\ge0\) with \(\lambda_2>m+M,\ c_m=(m+9)/3-C>0\),
\[
 q(\psi)\ge\tfrac14\|\nabla\psi\|^2+c_m\int |x|\,|\psi|^2 .
\]
The sector has compact resolvent and trivial kernel.

## Why it works

Fix one vector \(u=x^a\ne0\) and both remaining longitudinal coordinates. Restriction on the finite translate span of a smooth isotypic vector intertwines its stabilizer. Orthogonal branching gives \(\nu_1\ge\lambda_2\) for every surviving stabilizer type. On the two transverse vectors \(z\in\mathbb R^{16}\) the potential dominates \(|u|^2|z|^2\). Level \(n\) of \(-\Delta_z/4+|u|^2|z|^2\) has energy \(|u|(n+8)\) and polynomial degree at most \(n\), hence \(\nu_1\le n+M\). Levels through \(m\) disappear.

CHECKED. Scaling by \(\sqrt{2|u|}\) gives the stated energy. Average the same quarter of the gradient and the same potential over the three choices of \(u\), use \(\sum_a|x^a|\ge|x|\), and keep the other quarter for local compactness. The weighted term bounds the squared tail by \(q/(c_m R)\) outside radius \(R\).

In the paper's color action, use the sum of squared two-by-two minors of the rows \(((e_1+i e_2)\cdot x^a)_a\) and \(((e_3+i e_4)\cdot x^a)_a\), without conjugation. This gauge invariant highest vector has weight \((2,2,0,0)\) and value 1 at \((e_1,e_3,0)\). Its powers times a gauge-fixed fermionic highest vector and independent radial bumps populate arbitrarily high sectors.

## Limits

Large first weight alone does not suffice. The proof neither counts low sectors nor bounds the full heat trace. Compactness in one reducing subspace allows essential spectrum in others.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. Test a stabilizer of commuting holonomies on neutral slice functions. A scalar invariant can already occupy the transverse vacuum, and lattice rotations are discrete. Failed for excluding all low excitations. A sector-tail estimate would still need multiplicity control.
