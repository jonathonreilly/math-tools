---
name: A field-norm lower bound uniform over logarithm branches
does: Exclude short-range matrix logarithms of an isolated shift even with a small endpoint error.
use_when: Different decay moduli separate transport bands although total winding cancels.
kind: rigidity
field: Quantum channels
status: proved
checked: CHECKED by Codex on the trace reduction, algebraic norm and constants. No interacting-to-circulant stability constants checked.
source: https://hexagonmath.org/2612.07508v1 — Prime-ring support theorem and five-cycle arithmetic lemma · [TeX 14](../work/14.txt) lines 161, 322
found: 2026-12-27
---

## Statement

PROVED. For prime \(N\), \(N\nmid m\), cyclic shift \(S\), \(a>0\), any complex \(K\) satisfying \(e^K=aS\otimes I_m\) has a nonzero trace coefficient at every nonzero displacement in its block-circulant expansion. The same holds on an isolated such spectral subspace of a larger exponential. Quantitatively for \(N=5,m=3,a=1/4\), if \(K\) is block circulant of cyclic range one with \(\|K\|\le M,\ M\ge1\), and \(\epsilon=\|e^K-aS\otimes I_3\|\le a/2\), then \(\epsilon\ge2/[225(M+1)]\).

## Why it works

Commutation with the exponential preserves spectral subspaces and forces circulant form there. Determinants give Fourier traces \(m\log a+2\pi i x_j\), \(x_j=mj/N+n_j,\ n_j\in\mathbb Z\). CITED prime cyclotomic irreducibility forces a zero nonconstant Fourier coefficient to make all \(x_j\) equal, impossible.

CHECKED. On five cells add trace-log errors of modulus at most \(3[-\log(1-4\epsilon)]\le24\epsilon\), also \(\le3\log2\). Thus \(|x_j|\le H=(M+1)/2\). Range one makes the normalized Fourier coefficients at 2 and 3 at most \(4\epsilon\) in modulus. At each nontrivial fifth root \(z\) the coefficient is
\(((1-z)\sum n_jz^j-3)/(5(1-z))\).
The numerator is a nonzero algebraic integer. Multiplying the four conjugates gives \(16\epsilon^2H^2\ge5^{-5}\) since \(\prod(1-z)=5\).

## Limits

An approximate endpoint does not force an exactly invariant band. Obtain the circulant approximation separately. Time-dependent local products evade this logarithm obstruction.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED. No direct use. A positive self-adjoint transfer operator supplies no shift phases on an isolated decay circle.
