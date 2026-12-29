---
name: Rounding up block rank by a two-parameter deformation
does: Turn a defect smaller than one block into generic invertibility while retaining every linear relation among blocks.
use_when: The available witness is nearly full rank or a rational formula is defined with a nonzero but singular output.
kind: algebraic
field: Noncommutative algebra
status: proved
checked: CHECKED by Codex — checked the leading monomial, elimination order, specialization direction and an equality case. Rational enumeration costs were not checked.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Polynomial-Hitting-Lists-for-Noncommutative-Rational-Formulas-September-24-2026/Polynomial-Hitting-Lists-for-Noncommutative-Rational-Formulas-September-24-2026.pdf §3, division algebra lift and deformed pencils, §5 for simultaneous specialization
found: 2026-12-26
---

## Statement

**PROVED.** Let \(K\) have characteristic zero and contain a primitive \(d\)-th root \(\omega\), \(d\ge1\). Define \(De_j=\omega^je_j,\ Se_j=e_{j+1\bmod d}\). For independent variables \(p,r\) replace each \(R\in M_d(K)\) by
\[
 R^*=\sum_{a,b=0}^{d-1}c_{ab}p^ar^bD^aS^b,\qquad
 c_{ab}=d^{-1}\sum_{j=0}^{d-1}\omega^{-aj}R_{j,j-b}
\]
(indices modulo \(d\)). In a block matrix over \(K\), this common linear replacement gives rank over \(K(p,r)\) at least the old rank and divisible by \(d\). Thus a square matrix of order \(qd\) with rank above \((q-1)d\) becomes invertible. Any finite list meeting that test works simultaneously over the rational function field.

## Why it works

**CHECKED.** Fourier inversion along each cyclic diagonal recovers the input at \(p=r=1\), so an old nonzero minor survives generically. Put \(X=pD,\ Y=rS\). Then \(XY=\omega YX\). Ordered monomials are independent over \(K\) by their distinct scalar powers, and lexicographic leading terms multiply up to a nonzero phase. This gives a domain. Invert nonzero central polynomials in \(p^d,r^d\). Exponent reduction gives dimension \(d^2\) over \(K(p^d,r^d)\), so every nonzero element is invertible. Block elimination pivots on whole invertible blocks, giving rank in multiples of \(d\).

For a rational expression defined and nonzero at a tuple, lift the inputs. Every required inverse persists by induction since each determinant is a unit in the local ring at \((1,1)\). A nonzero output entry persists too. Now the entire output belongs to the division algebra, hence is invertible. For affine pencils with a variable constant block \(R_0^*\), include its determinant and normalize on the left by \((R_0^*)^{-1}\).

## Limits

The lift is linear. Products must be formed **after** lifting. Rank divisibility need not survive specialization. An entire zero block row shows why equality at \((q-1)d\) is insufficient. The input need not remain Hermitian, positive or unitary.

## Tried on

- **ARGUED — SU(2) Wilson theory (2026-12-26), failed for spectral control.** A small but nonzero eigenvalue passes the rank test. The deformation also leaves the compact group.
- **ARGUED — Black-box rational identity testing (2026-12-26), worked in the source for formulas.** Use [Taylor reversal](taylor-reversal.md) first, include one pencil per inverse occurrence and the root, then avoid the product of determinant zeros. For circuits the first test is the size of the simultaneous domain certificate after sharing.
