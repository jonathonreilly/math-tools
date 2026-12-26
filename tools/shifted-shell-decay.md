---
name: Integral scalar shifts for degenerate quadratic frequencies
does: Bound a local oscillatory integral by its denominator and the index defect of its shifted inverse.
use_when: A frequency may vanish on integral factors, and adding a scalar leaves the phase unchanged on the lattice.
kind: bound
field: Local harmonic analysis
status: proved
checked: CHECKED by Codex by direct polarization at the shifted frequency and an index ratio, independently of the Fourier inversion proof. Inverse support bounds not checked.
source: Denominator shells, scalar shift https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Equidistribution-of-Primitive-Quartic-Torus-Packets-for-Arbitrary-Orders-October-5-2026/build/manuscript/local-fourier.tex#L223-L311 | Intrinsic shell estimates https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Equidistribution-of-Primitive-Quartic-Torus-Packets-for-Arbitrary-Orders-October-5-2026/build/manuscript/local-fourier.tex#L405-L507
found: 2026-12-26
---

## Statement

PROVED for the local shell bound. Let \(E=\prod E_i\) be an étale cubic \(\mathbb Q_p\)-algebra, \(W\) free of rank two over it. Let the action \(\rho\) be self-adjoint for a nondegenerate symmetric \(\mathbb Q_p\)-bilinear form \(B\). Take a lattice \(L\) self-dual for \(B\), with \(Q_1(L)\subset\mathbb Z_p\), where \(Q_A(x)=B(\rho(A)x,x)/2\). Normalize measure to give \(L\) mass one, and use an additive character with kernel \(\mathbb Z_p\). For \(A=(A_i)\), let \(h_i=\max(0,-v_i(A_i))\) with \(v_i(0)=\infty\), \(H=\prod |\mathbb F_i|^{h_i}\) using residue fields, and \(\iota=1_{p\le5}\).

There exists \(s\in\{0,1,2,3\}\) such that \(\alpha=A+s\) is invertible, \(|N_{E/\mathbb Q_p}\alpha|_p\ge p^{-3\iota}H\), and for every \(u\in\mathbb Z_p^\times\)
\[
 \left|\int_L\psi(uQ_A(x))\,dx\right|
 \le p^{3\iota}H^{-1}p^{-j/2},\qquad
 j=\min\{k\ge0:p^k\rho(\alpha^{-1})L\subset L\}.
\]
Averaging over units preserves this bound.

## Why it works

Pole valuations are unchanged. For \(p>5\) each integral component forbids at most one candidate if a unit is required. For smaller primes forbid valuation strictly greater than \(v_i(p)\). Two different candidates cannot both fail since their difference has \(p\)-valuation at most one. Three factors exclude at most three shifts. Integrality makes the oscillatory integrand unchanged.

CHECKED alternative proof. Write \(T=\rho(\alpha)\). Squaring the integral and integrating over basepoints first gives modulus squared at most \([L:L\cap T^{-1}L]^{-1}\) by self-duality. Write \(p^{a_i}\) for the six elementary divisors of \(T\). Then
\[
 [L:L\cap T^{-1}L]=p^{\sum(-a_i)_+}
 =|\det T|_p\,p^{\sum(a_i)_+}
 \ge |N\alpha|_p^2 p^j
\]
since \(j=\max(0,\max_i a_i)\). Take square roots. This gets the stated decay directly, without the inverse-transform identity the paper uses for further support information.

## Limits

At \(p=2\), self-duality alone does not ensure that \(Q_1\) is integral. Rank two gives the exact norm exponent. Scalar shifts need not make the inverse preserve a nonmaximal lattice, which is why the additional factor can help. This estimate alone does not sum the nonscalar frequencies.

## Tried on

- Yang–Mills (2026-12-26, ARGUED, no direct use). The real Wilson weight lacks an integral period in this quadratic coefficient. Trying the shift on one plaquette changes its weight.
- Equidistribution for higher-degree orders (2026-12-26, ARGUED, untested). Look for a self-dual pencil of invariant quadratic forms before attempting a denominator expansion. Check the scalar period at ramified primes first.
