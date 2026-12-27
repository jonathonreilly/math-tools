---
name: Avoiding grid zeros at polynomial cost
does: Selects phase-shifted Fourier grids with convergent logarithmic averages and polynomial inverse norms.
use_when: A periodic surrogate differs only on a boundary but can hit exact symbol zeros or have exponentially small singular values.
kind: comparison
field: Harmonic analysis and determinants
status: proved
checked: CHECKED by hand here via one-variable slicing, a union bound and a finite-dimensional determinant estimate. The categorical length formula is not independently verified.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Synthetic-arithmetic-cohomology-II-Comparison-to-Galois-cohomology-December-25-2026/build/main.tex#L5139-L5223 (§9, determinant comparison and grid choice in the Mahler measure proof)
found: 2026-12-27
---

## Statement

**PROVED.** Let \(P\) be a fixed nonzero Laurent polynomial in \(d\) variables with integral coefficients. Pick a primitive integer direction distinguishing its exponent vectors and let \(b\) be the range of their dot products with it. For \(b>0\) and any \(B>db\), for all sufficiently large \(n\) there are \(\lambda_n\in\mathbb T^d\) such that on \(G_n=\lambda_n(\mu_n)^d\), where \(\mu_n\) denotes the \(n\)-th roots of unity,
\[
 \min_{G_n}|P|\ge n^{-B},\qquad
 n^{-d}\sum_{G_n}\log|P|\longrightarrow\int_{\mathbb T^d}\log|P|\,dm
\]
for normalized Haar measure \(m\). For a monomial the modulus is constant. Twisting the corner of the cyclic shift in coordinate \(i\) by \(\lambda_{n,i}^n\) realizes the translated grid.

## Why it works

**CHECKED.** Complete the direction to an integral unimodular change of variables. Up to a monomial, the polynomial in the last variable has degree \(b\) with leading coefficient of constant absolute value \(c>0\). Values below \(c\epsilon^b\) require distance below \(\epsilon\) to some root. The total arc measure is \(O_P(\epsilon)\), uniformly in the slice. This implies log integrability and a bad-translation probability \(O_P(n^{d-B/b})\). Grid averaging is an \(L^1\) contraction and is eventually exact on any fixed trigonometric polynomial. Approximation gives convergence in \(L^1\) over translations. Choose both good events simultaneously.

**CHECKED finite-dimensional companion estimate.** If invertible \(N\)-square matrices \(A,D\) differ by rank at most \(r\) and both \(\|D^{-1}A\|,\|A^{-1}D\|\le R\), then
\[
 N^{-1}|\log|\det A|-\log|\det D||\le (r/N)\log R .
\]
At least \(N-r\) eigenvalues of \(D^{-1}A\) equal one and the rest have moduli between \(1/R\) and \(R\). For boundary fraction \(O(1/n)\), polynomial conditioning suffices.

**PROVED / CITED.** II uses a Banach volume analogue and rank limits of successively joined nilpotent shifts on rectangle lattices from I. The interior Laurent multiplication for primitive \(P\) has full column rank modulo every prime. The limiting cokernel can vanish on every finite reduction and still have positive counting length, for example \(\log 2\) for \(P=2-z\). The elementary grid lemma is independent of the lattice construction.

## Limits

A good twist need not be the periodic twist. The finite matrix estimate needs both directions of control. A rank-one change from \(I_N\) to \(\operatorname{diag}(e^{-N},1,\ldots,1)\) already changes normalized log determinant by one.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), failed for direct use.** A twist can regularize the free symbol. Undoing it by boundary rank in four dimensions leaves a total cost of order \(D^3\log D\) with polynomial conditioning. The target is an unnormalized order-one bound. The argument works equally for a free photon.
- **ARGUED · Lehmer's problem (2026-12-27).** Useful for approximating a fixed Mahler measure with unit-circle zeros. The exponent depends on degree, and the argument supplies no degree-independent positive lower bound. Untested as part of a uniform estimate.
