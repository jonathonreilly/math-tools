---
name: Reciprocity forces equality in positive triangular updates
does: Upgrade local inclusions to equalities by comparing reciprocal endpoint data in both directions.
use_when: Codimension-one calculations miss possible small support quotients and the endpoint polynomials have a strict degree bound.
kind: rigidity
field: Moment graphs and representation theory
status: proved
checked: CHECKED by Codex by a scalar sum argument and a codimension-two counterexample.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Combinatorial-Invariance-of-Kazhdan-Lusztig-Polynomials-September-24-2026/paper.pdf §§4–6, plane localization, edge-image bound and simultaneous induction
found: 2026-12-26
---

## Statement

**PROVED (comparison in §6, abstracted).** Take a finite poset with least element \(u\). For every \(0<q<1\) let \(p,p'\) be vectors of real Laurent polynomials in \(q^{1/2}\), equal off \(u\), with \(p_u-p'_u\) supported in strictly negative degrees. Suppose a schedule of updates \(M_i=I+t_i E_{x_i y_i}\), \(x_i<y_i,\ t_i\ge0\), obeys
\[
 D_0=p(q^{-1}),\quad D_r=p(q),\quad D_i\le M_iD_{i-1},\qquad
 p'(q)=M_r\cdots M_1p'(q^{-1}).
\]
Assume the same hypotheses with roles reversed, possibly another schedule. Then \(p=p'\) and every update is exact on both sides. If each slack is a positive multiple of a convergent Hilbert series of a graded quotient with finite pieces, each quotient vanishes.

## Why it works

The product has unit diagonal and nonnegative entries. Subtracting the exact identity at \(u\) gives \(\Delta(q)\le\Delta(q^{-1})\), where \(\Delta=p_u-p'_u\). Reversal forces equality, disjoint exponent supports force zero. **CHECKED.** For a separate check run the exact schedule from \(D_0\). The sum of coordinate differences from the actual state increases by at least the sum of the current slacks since the difference is nonnegative and every column sum is at least one. It ends at zero.

In the paper remove upward edge conditions in an order transported from a second interval. The source restriction image \(I_e\) lies in \(f_eJ_e\) where \(J_e\) is the upper endpoint image. Plane localization gives valuations of \(f_e\) by differences of later-edge counts. Testing height-one primes works for inclusion because the target is free of full generic rank. With \(d\) the edge length, the degree shift \((d-1)/2\) and one linear quotient give normalized cost \(q^{-d/2}q^{(d-1)/2}(1-q)=q^{-1/2}-q^{1/2}\). **CITED** Dyer's path formula identifies the product used in reciprocity. **PROVED** equality then makes the images free over the edge hypersurface, so adding constraints backwards preserves graded freeness by a length-one resolution.

## Limits

**CHECKED.** In \(\mathbb R[x,y]\) the ideal \((x,y)\) agrees with the whole ring at every height-one prime but the quotient has Hilbert series \(1\). A degree-zero discrepancy would also survive reciprocity. I did not independently verify the root-plane transport, sheaf decomposition or cited path theorem.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26), no current application.** For a comparison of blocking schedules, first exhibit both exact endpoint identities and slack of fixed sign. Wilson free energies with bulk subtraction supply neither automatically. A persistent constant discrepancy already defeats the reciprocal argument.
