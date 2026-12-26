---
name: Localized energy for a tridiagonal transport equation
does: A transport defect supported over E bounds each angular mode using gradient energy only over E.
use_when: Cutting out a singular set makes the global derivative cost diverge but the local cost stays bounded.
kind: bound
field: Flat geometry and transport
status: proved
checked: Codex by hand, spectral sign, support restriction, annular scaling and endpoint constants
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Weak-mixing-of-triangular-billiards-with-an-irrational-angle-October-5-2026/weak-mixing-triangular-billiards.pdf §3, first and last lemmas and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Ergodicity-of-triangular-billiards-with-an-irrational-angle-September-25-2026/Ergodicity-of-triangular-billiards-with-an-irrational-angle-September-25-2026.pdf §4, both lemmas
found: 2026-12-22
---

## Statement

**PROVED.** Double a fixed nondegenerate Euclidean triangle along its sides, orient the double and delete the vertices. Use probability area on the resulting flat surface \(M\) and uniform angular probability on each unit tangent circle. In oriented flat coordinates write
\[
 d=(\partial_x-i\partial_y)/2,\quad \bar d=(\partial_x+i\partial_y)/2,\quad
 X=e^{i\theta}d+e^{-i\theta}\bar d,\quad A=X-i\lambda,\qquad \lambda\in\mathbb R.
\]
Write \(w=\sum w_j e^{ij\theta}\). The \(w_j\) change by constant unitary factors under chart rotations. Suppose \(w\) has compact spatial support in the regular surface, is smooth in position with values in angular \(L^2\), and \(Aw=0\) over the complement of measurable \(E\subset M\). For every integer \(m\), put \(D_j=\|\nabla w_j\|_2^2/4\). Then
\[
 \tfrac12 D_m+D_{m+1}\le
 \|Aw\|_2\,\|\mathbf1_E\nabla w\|_2+
 \tfrac12\lambda^2\|w_{m+1}\|_2^2 .
\]
For \(\lambda=0\), \(D_m\le\|Xw\|_2\|\mathbf1_E\nabla w\|_2\) already for compactly supported \(L^2\) fields with both horizontal weak derivatives in \(L^2\).

**PROVED.** Consequently every bounded local distributional solution \(Ah=0\) has \(\sup_j\|\nabla h_j\|_2\le C_{M,\lambda}\|h\|_\infty\). This assertion needs no global flow hypothesis.

## Why it works

**CHECKED.** Compact support and commuting derivatives give \(\|dw_j\|^2=\|\bar d w_j\|^2=D_j\). With inner products linear first, put \(C_j=\Re\langle i\lambda w_{j+1},dw_j\rangle\). Expanding a difference of squares and moving \(\bar d\) across gives
\[
 D_j-D_{j+2}=\Re\langle(Aw)_{j+1},dw_j-\bar d w_{j+2}\rangle+C_j-C_{j+1}.
\]
The sign follows from \(\Re\langle-i\lambda d w_{j+1},w_{j+2}\rangle=C_{j+1}\). Sum from \(m\) to infinity by **ones** so the correction also cancels. High endpoints vanish by square summability for the smooth test field. Restrict before applying Cauchy–Schwarz. Pointwise the sum of squared differences is at most \(2\sum_j(|dw_j|^2+|\bar d w_j|^2)\). Absorb \(C_m\) by Young's inequality. At zero frequency one parity suffices.

**PROVED.** Smooth \(h\) by a radial kernel of radius \(\epsilon\) on embedded flat disks, then cut off inside a fixed large multiple of \(\epsilon\) from each tip. Only the cutoff contributes to the defect. **CHECKED.** On its annuli both factors cost \(O(\|h\|_\infty/\epsilon)\) pointwise on area \(O_M(\epsilon^2)\). The product of the two local \(L^2\) norms stays bounded. Take weak limits for each fixed mode.

## Limits

**CHECKED.** A tube of area \(O(\epsilon)\) would allow an \(\epsilon^{-1}\) loss in this product. No summation over infinitely many modes follows. Curvature can add a commutator term in the equality of the two energies. I did not check uniformity under degenerating triangles, which is not asserted.

## Tried on

- **ARGUED • Yang–Mills (2026-12-22, open).** Try a cutoff on near-degenerate block holonomies and localize both derivative costs there. First test the two adjoint squares on one nontrivial SU(2) representation. Raising and lowering have unequal squared norms on a highest weight vector, so the literal flat identity fails. Any replacement must retain and sign the commutator and control tube mass uniformly in the mesh. No such bound here.
- **ARGUED • Polygonal billiards (2026-12-22, open).** This tackles regularity near corners in the mixing problem. It supplies no decay in time.
