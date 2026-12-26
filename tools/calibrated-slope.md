---
name: Signed integral enclosures at equal slope
does: Two integral identities turn profile envelopes into a rigorous bound on a similarity coefficient, including nonstationary profiles.
use_when: An unknown density has controlled logarithmic derivative and an extra zero integral is available to reduce cancellation losses.
kind: computation-to-proof
field: Critical self-similar parabolic equations
status: proved
checked: CHECKED by Codex — derived the sign conversion and nonlocal variation kernels. No execution or Lean verification of the paper’s numerical bounds.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Microscopic-jamming-in-the-negative-spherical-perceptron-September-24-2026/build/main.tex#L8181-L8434 §10, inverse coordinates and signs | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Microscopic-jamming-in-the-negative-spherical-perceptron-September-24-2026/build/main.tex#L8604-L8637 §10, contraction | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Microscopic-jamming-in-the-negative-spherical-perceptron-September-24-2026/build/main.tex#L8871-L8926 §12, certification interface
found: 2026-12-22
---

## Statement

**PROVED, analytic test.** For \(0<k<1\) let \(V,P>0\), \(l=1-k,\ t=k l\). Define
\[
 M(k)=\int_0^k j/V(j)\,dj,\qquad X(k)=\int_k^1(1-j)/V(j)\,dj.
\]
Assume the primitives are finite, the following integrals absolutely convergent and
\[
 \int_0^1(P/V)(MX-t)\,dk=0,\qquad
 \int_0^1 PV\,dk=2A\int_0^1(P/V)k t\,dk.
\]
For a trial \(\xi\) and \(c\ge0\), set \(S=c(MX-t)-2\xi kt\). Then
\[
 N_\xi=\int_0^1(P/V)(V^2+S)\,dk=(A-\xi)D,\quad
 D=2\int_0^1(P/V)kt\,dk>0 .
\]
For a family indexed by all translated times \(v\), if \(d=\sup_v|A(v)-\xi|<\infty\) and each test has \(|N_\xi(v)|\le c_0 d D(v)\) for one \(c_0<1\), then \(A\equiv\xi\).

## Why it works

**CHECKED.** Comparing profiles at the same slope \(k=-M_z\), \(V=M_{zz}>0\), gives \(dz/dk=-1/V\) and fixes the origin by \(z=X-M\). The first identity allows tuning \(c\) without moving the zero. With \(c=0,\xi\ge0\) replace \(V\) by an upper envelope \(V_h\). Choose \(p_h>0\) with log derivative below that of \(P\) on a closed interior interval. If every right cumulative of \(p_h(V_h-2\xi kt/V_h)\) is nonpositive there, so is its integral against the increasing ratio \(P/p_h\), by integration by parts. Pay for omitted tails separately.

For sharper bounds interpolate \(\log V,\log P\) linearly, with increments \(e,b\). When differentiation and Fubini are justified by absolute integrable majorants, the derivative is \(\int_0^1(g_P b+g_V e)\,dk\) with
\[
 g_P=(P/V)(V^2+S),\quad
 g_V=(P/V)(V^2-S)
 -\frac{ck}{V}\int_k^1(PX/V)(j)\,dj
 -\frac{cl}{V}\int_0^k(PM/V)(j)\,dj.
\]
The last terms follow by exchanging the order of integration in the two primitive variations. Bounding these signed coefficients before taking absolute values preserves cancellations. The contraction follows by taking a supremum.

## Limits

**PROVED by the paper with computer assistance.** The specific root enclosure and contraction require the full interval tests, exterior inequalities and common normalization. Those inputs were not replayed. Interpolation concerns the functional only. A stationary ansatz alone says nothing about other entire limits.

## Tried on

- **ARGUED · SU(2) (2026-12-22), open as a test design.** Try adding a zero Schwinger–Dyson identity to a signed difference of two box responses before bounding it. Require the identity separately on each periodic volume, including winding terms. If right cumulatives change sign under all allowed coefficients or there is no controlled density order, the coarse test fails. No Wilson slope coordinate is supplied by the paper.
