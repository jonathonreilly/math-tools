---
name: Tensor occurrence by simultaneous top and socle bounds
does: Converts occurrence of a highest weight into existence of a doubled-quiver representation satisfying quadratic equations and rank bounds.
use_when: Both outside weights impose inequalities and it is difficult to keep two separate basis choices compatible.
kind: algebraic
field: Lie theory and quiver representations
status: proved
checked: Codex by hand, left versus right quotient, openness, single-vertex case and coefficient count, external basis results not replayed
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Tensor-Saturation-for-Even-Spin-Groups-September-24-2026/Tensor-Saturation-for-Even-Spin-Groups-September-24-2026.pdf §2.2 and §6.1, tensor criterion
found: 2026-12-22
---

## Statement

**PROVED, using CITED semicanonical coordinates.** For a finite simply laced Dynkin diagram, possibly disconnected, take the simply connected complex semisimple group, simple roots \(\alpha_i\) of squared length two and dominant integral weights \(\lambda,\mu,\xi\). Suppose \(\lambda+\mu-\xi=\sum_i d_i\alpha_i\) with nonnegative integral \(d_i\). Orient the edges arbitrarily and add the reverse of each. Take complex spaces \(M_i\) of dimensions \(d_i\). Then \(V(\xi)\) occurs in \(V(\lambda)\otimes V(\mu)\) iff there exist linear arrow maps as follows.

- For each original arrow \(u:i\to j\) and reverse \(v:j\to i\) contribute \(+uv\) at \(j\) and \(-vu\) at \(i\). The sum at each vertex must vanish.
- At \(i\), the codimension of the sum of the images of all incoming arrows is at most \(\langle\lambda,\alpha_i^\vee\rangle\).
- At \(i\), the dimension of the common kernel of all outgoing arrows is at most \(\langle\mu,\alpha_i^\vee\rangle\).

Both rank tests use the doubled diagram. The two quantities are the dimensions of the vertex top and socle respectively.

## Why it works

**PROVED.** In \(U=U(\mathfrak n^-)\) with Chevalley generators \(f_i\), put \(\lambda_i=\langle\lambda,\alpha_i^\vee\rangle\) and similarly for \(\mu_i\). The highest-coordinate description gives the degree-\(d\) quotient by
\[
 \sum_i f_i^{\lambda_i+1}U+\sum_i U f_i^{\mu_i+1}.
\]
**CITED.** In the semicanonical realization, generic evaluation on irreducible components identifies \(U_d\) with the coordinate space of the components. The summands with powers on the left detect top at least \(\lambda_i+1\), those with powers on the right detect socle at least \(\mu_i+1\). The convention counts the submodule as the right factor. These are the generic-component and filtration results referenced in §6.1.

**CHECKED.** In a single common coordinate system the quotient survives precisely when some component escapes every forbidden coordinate set. The allowed conditions are open by minors of a horizontal concatenation for incoming maps and a vertical stack for outgoing ones. Finitely many nonempty open subsets of an irreducible component meet, so generic bounds yield one module. Conversely a witness lies on a component where each holds generically. An isolated vertex gives \(d\le\min(\lambda_1,\mu_1)\), the usual rank-one range since \(\xi_1=\lambda_1+\mu_1-2d\).

## Limits

**CHECKED.** Existence on different components for the different tests would not suffice. This criterion alone supplies no multiplicity estimate from a single witness. I did not verify the cited coordinate and filtration theorems from their original sources. Finite Dynkin type is part of the hypothesis.

## Tried on

- **ARGUED • Yang–Mills (2026-12-22, no new SU(2) bound).** For rank one the test reduces to the existing angular momentum constraint. It controls support, leaving both weights and the count of repeated internal couplings open.
- **ARGUED • Simply laced tensor saturation (2026-12-22, exploratory).** Try to descend the module inequalities from dimensions \(Nd_i\) to \(d_i\) at an exceptional branching vertex. Test simultaneous incoming and outgoing rank loss first.
