---
name: Detecting a critical Hankel tail by two dilated tests
does: Reduces a change of Hankel order to one vector and detects that vector by a logarithmic pairing.
use_when: An order-two spectral support estimate is available and two linked channels may obstruct order zero.
kind: rigidity
field: Harmonic analysis in quantum field theory
status: proved
checked: CHECKED by Codex for the Bessel transfer, dilation power, cancellation of divergent tails and logarithmic coefficient. The two-horizon dispersion identity was not independently derived.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Scale-and-conformal-symmetry-in-four-dimensional-operational-quantum-field-theory-September-26-2026/main.pdf §4, exact tail, plateau and order-zero comparison
found: 2026-12-28
---

## Statement

PROVED. Use the unitary transforms \(\mathcal H_\nu F(M)=\int_0^\infty J_\nu(Mv)F(v)v\,dv\). Let \(U_c:L^2(M\,dM)\to L^2(\lambda\,d\lambda;\mathcal K)\) be bounded, linear in a channel label \(c\), intertwining \(f(M)\mapsto e^s f(e^s M)\) with \(\psi(\lambda)\mapsto e^{-s}\psi(e^{-s}\lambda)\). Suppose for every \(R>0\), \(U_c\mathcal H_2\) preserves support below \(R\). Then for \(F\in C_c^\infty(0,R)\) one fixed \(d_c\in\mathcal K\) gives
\[
 U_c\mathcal H_0F(\lambda)=\lambda^{-2}d_c\int vF(v)\,dv\quad(\lambda>R\ \text{a.e.}).
\]
If this holds for \(c=l,j,s\) and the combinations \(l+j,\ l/3+s\) already preserve order-zero support, then \(d_j=-d_l,\ d_s=-d_l/3\).

Here is the sufficient pairing test with its analytic input separated. Take a smooth compact annular \(F\) of moment one, \(G=\mathcal H_0F,\ f_L=G-G(L\,\cdot)\), \(L>1\). Let \(A_L(\lambda)\) be uniformly bounded operator multipliers converging strongly to identity when \(\lambda,L/\lambda\to\infty\). If
\[
 \langle\lambda U_j f_L,A_L\lambda U_s f_L\rangle=o(\log L),
\]
then \(U_l\mathcal H_0\) preserves support below every \(R\). The same test works after \(O(1)\) perturbations in each weighted output norm.

## Why it works

The Bessel recurrence gives \(\mathcal H_2\mathcal H_0F(v)=2v^{-2}\int_0^v rF(r)dr-F(v)\). A zero moment therefore rules out all leakage. Overlapping intervals identify a common coefficient, and the moment scales by \(e^s\) under the input dilation, forcing the power \(-2\).

CHECKED. The rescaled annular input \(L^{-2}F(\cdot/L)\) has moment one too. The tails cancel exactly above \(LR\). Below \(LR\) the weighted norm of the rescaled term is bounded by \(LR\,L^{-1}\|G\|\). Thus \(\lambda U_c f_L=1_{(1,L)}\lambda^{-1}d_c+O_{L^2}(1)\), with fixed-ratio end intervals absorbed. The pairing divided by \(\log L\) tends to \(\langle d_j,d_s\rangle=\|d_l\|^2/3\) by changing to \(\lambda=L^u,\ 0<u<1\) and bounded convergence. The assumed small pairing forces zero.

In §4 the test comes from the same causal commutator evaluated on opposite horizons. A radial quadratic plateau gives a common nonzero factor on both scalar channels. The first moment of the transverse measure kills the bulk derivative term and a first-harmonic estimate bounds the other error. Those are substantive inputs.

## Limits

One nonzero-moment wave by itself may have infinite weighted norm. The zero spectral summand is immaterial after multiplication by \(\lambda\). Exact homogeneity and a small comparison pairing are essential for the stated conclusion.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, untested. In a short-distance dispersion calculation compare a subtracted pair of scales before estimating either term. Test first whether running coupling leaves an error \(o(\log L)\) and whether the two channel signs are fixed. No dilation intertwiner for the massive Hamiltonian is expected.
