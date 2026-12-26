---
name: Grade positivity from fixed-radius insertions
does: Prove positivity on every energy space using positive sums of insertions before a Hilbert norm on the output is known.
use_when: An indefinite graded form is positive on a family closed under the energy operator and the tested sums converge past one radius.
kind: algebraic
field: Vertex operator algebras
status: proved
checked: Codex checked the weighted density, fixed-radius differentiation and spanning requirement by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Strongly-rational-unitary-vertex-operator-algebras-and-conformal-nets-September-25-2026/paper.pdf §§6.1–6.3, especially extraction in §6.3
found: 2026-12-22
---

## Statement

**PROVED** in the fusion argument. **CHECKED** abstract form. Let \(X=\bigoplus_{\lambda\in\Lambda} X_\lambda\) be algebraically graded by a countable real set bounded below. Let \(h\) be a nondegenerate sesquilinear form making distinct grades orthogonal. On the product completion let \(L\) multiply component \(\lambda\) by \(\lambda\). Suppose a linear space \(S\) of completed vectors is \(L\)-stable and projects onto every \(X_\lambda\). For every \(x\in S\) suppose
\[
 \sum_\lambda h(x_\lambda,x_\lambda)\in[0,\infty),\qquad
 \sum_\lambda e^{\epsilon\lambda}|h(x_\lambda,x_\lambda)|<\infty
\]
for some \(\epsilon>0\) allowed to depend on \(x\). Then \(h\) is Hermitian positive definite on \(X\).

## Why it works

**CHECKED.** Put \(c_\lambda=h(x_\lambda,x_\lambda)\). Test \(p(L)x\) to get positivity of all sums with weights \(|p(\lambda)|^2\). In \(L^2(\nu)\), \(\nu=\sum |c_\lambda|\delta_\lambda\), polynomials are dense. An orthogonal function times \(\nu\) has a smaller exponential moment by Cauchy–Schwarz. Its Laplace transform is analytic across the imaginary axis and all derivatives vanish at zero. Fourier uniqueness kills the measure. Approximate an atom indicator in \(L^2\), then its square in \(L^1\), to obtain \(c_\lambda\ge0\). Surjectivity and polarization give semidefiniteness and Hermiticity. Every null vector would lie in the radical.

**PROVED** implementation. Use finite sums of charge insertions \(Y(a,r)b\) at the same \(0<r<1\). Acting with \(L_0\) adds insertions on the two inputs and \(rY(L_{-1}a,r)b\), preserving that family. Increase only the inner radius to \(z\in(r,1/r)\) in an absolutely convergent pairing. A grade gains \((z/r)^\lambda\) times input-dependent constants. Universal generation of coefficients supplies grade surjectivity. This avoids assuming a positive norm on the fusion product.

## Limits

**ARGUED.** Total positivity for single insertions is insufficient. One needs all linear combinations and polynomial tests at the same radius. The Hilbert-space construction of the transported Gram forms and the cited category equivalences were not independently checked. This argument does not bound the lowest nonzero energy.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open as a falsifier.** For a positive spectral measure of a vacuum-subtracted field test \((E-\Delta)|p(E)|^2e^{-\tau E}\) at fixed physical \(\tau\). A negative finite Hankel form kills the proposed lower bound on that sector. Passing finitely many tests gives no gap. A full proof would need all polynomials, a dense field family and a uniform positive \(\Delta\).
- **ARGUED · Unitarity of fusion products (2026-12-22), untested outside the stated class.** Check absolute convergence at a larger radius before invoking moment separation.
