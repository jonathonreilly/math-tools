---
name: Coercivity of constrained products from signed shear rates
does: Turn separate one-sided exponential envelopes into an absolute integral bound with an explicit loss.
use_when: The constraints are linear and each local factor damps only one shear.
kind: bound
field: State integrals and quantum topology
status: proved
checked: CHECKED by Codex by a rank test and integration of homothetic sublevel sets. Dilogarithm bounds are CITED.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/andersen-kashaev-teichmuller-tqft.html §§3–4, AL 3.13(5), AL 3.11
found: 2026-12-28
---

## Statement

**PROVED** AL 3.13(5) for a closed state integral. **CHECKED** quantitative version. Let \(L:\mathbb R^m\to\mathbb R^r\) be onto, \(E=\ker L\) of dimension \(d>0\), \(u_t\) finitely many linear forms. Suppose measurable factors on \(E\) satisfy
\[
|F_t(x)|\le C_t e^{-a_t (u_t(x))_+-b_t(-u_t(x))_+},
\qquad a_t,b_t>0.
\]
Write \(\rho\) for the sum of the nonnegative costs. If \(E\cap\bigcap_t\ker u_t=0\), put \(\kappa=\min_{\|x\|_\infty=1,\ x\in E}\rho(x)\). Then for translation-invariant Lebesgue measure \(\mu\) on \(E\),
\[
\int_E|\prod F_t|\,d\mu\le(\prod C_t)d!\,\mu\{\rho\le1\}
\le(\prod C_t)d!\,\kappa^{-d}\mu(B_\infty\cap E).
\]
Use \(B_\infty=\{\|x\|_\infty\le1\}\). At \(d=0\) use the mass at the origin.

## Why it works

**CHECKED**. Positivity on the compact unit shell is equivalent to the joint rank test. Minimize separately on each of its \(2m\) faces, replacing positive parts with nonnegative slack variables bounded below by the corresponding signed shear. Positive homogeneity gives \(\mu\{\rho\le s\}=s^d\mu\{\rho\le1\}\). Integrate against \(e^{-s}ds\). Symmetry of the two rates is unnecessary.

**CITED**. For ordered tetrahedra with positive angles summing to \(\pi\), the paper uses the face relation \(x_0-x_1+x_2=0\), shear \(x_3-x_2\), and rates \(Q\alpha_1,Q\alpha_2\) for \(Q>0\) from the quantum dilogarithm bound.

## Limits

If all shears vanish along a line, the envelope integral diverges, though phases may save the actual integral. Measure normalization includes any coarea factor. Even fixed \(\kappa>0\) leaves dimension, volume and normalization costs.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28).** Test a linearized plaquette envelope after tree gauge fixing on a periodic lattice. Constant commuting holonomies survive with zero curvature and nonzero periods. The unmodified rank test fails. Compactness keeps the original integral finite. A useful comparison would have to integrate these modes and cancel bulk constants on both boxes.
