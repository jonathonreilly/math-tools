---
name: Charge cancellation by complementary minors
does: A neutral complex dipole variance is exactly four times a squared charge ratio, cancelling a quadratic radial mode.
use_when: A square-root correlation has a signed Coulomb expansion and a borderline scalar term.
kind: algebraic
field: Conformal Ising theory
status: proved
checked: CHECKED by Codex — compared the independent exterior-algebra and determinantal derivations, and checked the square-root coefficient. No reconstruction of the radial Hilbert space.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Conformal-universality-of-bulk-Ising-correlations-under-weak-interactions-September-23-2026/build/sections/radial.tex#L147-L387 §4, charge identity and low spectrum | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/SLE3-universality-for-weak-finite-range-Ising-interactions-September-23-2026/build/sections/03-transfer.tex#L646-L730 §3, charged sums
found: 2026-12-22
---

## Statement

**PROVED.** For \(2m\ge2\) distinct complex \(z_i\), sum
\(w(u)=\prod_{i<j}|z_i-z_j|^{u_i u_j/2}\)
over signs of sum \(q\) to get \(A_q\). Under normalized weights conditioned on sum zero,
\[
 E_0|\sum_i u_i z_i|^2=4(A_2/A_0)^2.
\]
If \(|z_i|\le1\), then every \(A_q\le A_0\).

## Why it works

**PROVED.** Give site \(i\) mass \(w_i=\prod_{j\ne i}|z_i-z_j|^{-1}\). Up to a common factor the weight on the plus subset \(I\) is \(|\Delta(z_I)|^2\prod_I w_i\), with \(\Delta\) Vandermonde. Cauchy–Binet gives its size-\(k\) sum \(Z_k=\prod_{j<k}h_j\) for monic orthogonal squared norms \(h_j\). Complementation gives \(h_m h_{m-1}=1\). For \(P\) the projection to degrees below \(m\), the first two inclusion minors give
\(\operatorname{Var}(\sum_I z_i)=\|(1-P)M_zP\|_{\rm HS}^2=h_m/h_{m-1}\).
Only the last column escapes. Complement symmetry centers the signed sum, doubling its fluctuation. Now \(A_2/A_0=h_m\). On the disk test the monic minimizer against \(z p_{j-1}\) to obtain decreasing norms.

**CHECKED via the other paper.** In two copies group by agreement and disagreement. All cross distances cancel. On either even group of size \(2l\) the remaining sign dependence is \(|\Delta_+\Delta_-|^2\). These are squared coordinates of the one-particle-per-site projection of the wedge of both colors of degrees \(0,\dots,l-1\). The wedge is a color singlet. The squared norm after a \(z\)-weighted Pauli \(3\) action is twice that for the raising matrix by rotational invariance. Raising replaces only the last minus column by the next plus column, giving the charge-two sum. The two groups contribute equally and the mixed dipole term is odd, explaining the factor four.

**CHECKED.** For two lists with ratios \(a,b\), the quarter-turn-invariant terms of the normalized correlation square through order two are \(1+2ab t+a^2b^2t^2\). The last term comes from the product of the two variances divided by 16. Since the linear term is already invariant, the square root has zero invariant quadratic term. This gains a power beyond the area cost.

## Limits

**ARGUED.** The exponent \(1/2\), complementation and projection structure matter. Averaging the square before taking its root could fail with an angular linear term.

## Tried on

- **ARGUED · SU(2) (2026-12-22), no direct use.** The color group here acts on a determinant expansion. Test any proposed Wilson analogue first for a rank-one escape under multiplication. Gauge invariance alone does not supply this projection or the needed coefficient identity.
