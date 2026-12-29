---
name: Endpoint suppression by inverse phase curvature
does: Produce a nearly unimodular continuous profile with small in-band coefficients and a summable out-of-band error.
use_when: A taper would destroy a pointwise lower bound and the leading stationary contributions can be made coherent.
kind: construction
field: Harmonic analysis
status: proved
checked: CHECKED by Codex, Legendre phase sign, coherent sum and cancellation of exterior boundary terms
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Ultraflat-real-Littlewood-polynomials-October-5-2026/ultraflat-real-littlewood-polynomials.pdf §§4–6
found: 2026-12-26
---

## Statement

**PROVED** For every sufficiently small \(\delta>0\) and all integers \(N\) sufficiently large depending on \(\delta\), there is a continuous \(B_N\) on \(\mathbb T\) with \(B_N(-t)=\overline{B_N(t)}\),
\[
 1\le|B_N|\le1+C\delta,\quad
 \sqrt N\max_{0\le k<N}|\widehat B_N(k)|\le1+C\sqrt\delta,\quad
 \sum_{k\notin[0,N)}|\widehat B_N(k)|\le K_\delta/N .
\]
Here \(C\) is absolute. Fourier coefficients use \(e(-kt)=\exp(-2\pi ikt)\).

## Why it works

**CHECKED** Take the data of [chirp-spreading](chirp-spreading.md) and [signed-arc-packing](signed-arc-packing.md). For \(\lambda=a\cdot v,\ w=|\lambda|\) center a wave at \(t_*=-a\cdot\theta_h\bmod1\). On an interior symmetric subinterval of the \(h\)-th of \(H\) equal frequency blocks, choose \(Q_h''=\chi_h^2\), \(Q_h'=0\) at the midpoint, with smooth symmetric \(\sigma\le\chi_h\le1\), equal to small \(\sigma>0\) near the ends and \(\int\chi_h^2\ge(1-\delta)/H\). Invert \(t=t_*-\lambda Q_h'(x)\) and set
\[
 \psi(t)=(t-t_*)x+\lambda Q_h(x),\qquad
 B_N(t)=c_a w^{-1/2}e(\operatorname{sgn}(\lambda)/8+N\psi(t)).
\]
Then \(\psi'=x,\ \psi''=-1/(\lambda\chi_h^2)\). The stationary phase sign cancels the eighth turn. With a common interior cutoff \(G_h\) whose transition lies where \(\chi_h=\sigma\), the scaled leading terms at \(x=k/N\) sum to \(G_h(x)\chi_h(x)F(k\theta_h+NvQ_h(x))\). Only one block contributes. Endpoint pieces cost \(O(\sigma\sum_{a,h}|c_a|)\), arbitrarily small with fixed data.

## Limits

**PROVED** The uncovered length is \(O(\delta)\). Use the derivative sweeps of [gap-chirps](gap-chirps.md) with linear interpolation of endpoint moduli and affine phase offsets. **CHECKED** Matching values and leading derivatives cancels \(B_N(t)e(-kt)/(2\pi i(N\psi'-k))\) across joins. Outside the band the denominator is bounded below by a data-dependent multiple of \(N+|k|\). Another integration gives \(O_{\rm data}((N+|k|)^{-2})\). Constants depend on the smallest gap and \(\sigma\). Uniform stationary phase was not fully audited. Parseval after projection and division by \(1+C\sqrt\delta\) yields defect fraction \(O(\sqrt\delta)+o(1)\) for [defect-rounding](defect-rounding.md).

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) · No direct use seen. The coherent sum requires a common linear phase for all labels and freely adjustable curvature.
