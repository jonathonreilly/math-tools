---
name: Integer ODE residuals and inward Riccati shooting
does: Polynomial residuals and one-sided drift bounds certify a positive eigenfunction match despite inaccurate far-field data.
use_when: A spectral parameter is located by matching two decaying branches and outward integration is unstable.
kind: computation-to-proof
field: Computer-assisted spectral analysis
status: proved
checked: CHECKED by Codex — verified the finite-cell norm implication and inward variation-of-constants criterion. Did not run the supplied code or verify its interval outputs.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Microscopic-jamming-in-the-negative-spherical-perceptron-September-24-2026/build/main.tex#L8928-L9024 §12, integer residuals | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Microscopic-jamming-in-the-negative-spherical-perceptron-September-24-2026/build/main.tex#L9135-L9206 §12, inward shooting | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Microscopic-jamming-in-the-negative-spherical-perceptron-September-24-2026/build/main.tex#L9464-L9510 §12, reported run
found: 2026-12-22
---

## Statement

**PROVED, sufficient certificate extracted from §12.** On a half interval \(0\le x\le R\) suppose a continuous piecewise differentiable trial log derivative \(\widetilde S\) and a true Riccati branch from \(R\) have error \(E=S-\widetilde S\) satisfying
\[
 E'=(2\beta-2\widetilde S-E)E+f,\quad |f|\le F,\quad |E(R)|\le e_R.
\]
Assume continuous bounded equation data on the finite interval and valid piecewise bounds. While \(|E|\le b\), let \(g\) be an integrable lower bound on the parenthesized coefficient. If
\[
 H(x)=e_R e^{-\int_x^R g}+F\int_x^R e^{-\int_x^t g}\,dt,\qquad \sup_x H(x)< b ,
\]
the branch extends to zero and \(|E(x)|\le H(x)\). Apply on both sides using outward coordinates. At two trial parameters suppose the sums of the two approximate log derivatives at zero have opposite signs, each of magnitude greater than the sum of the corresponding \(H(0)\)'s. With continuous dependence throughout the bracket, positive half-line solutions having the correct decaying tails, and these controls throughout to ensure extension, a matched positive solution exists. For a confining scalar self-adjoint Schrödinger problem with that solution square integrable in the operator domain, it gives the lowest eigenvalue.

## Why it works

**CHECKED.** Integrate backwards from \(R\). The lower drift bound controls amplification by \(e^{-\int_x^t g}\), including partial cells. The strict estimate precludes a first exit and bounded log derivative prevents an interior zero. At a match, scale the positive solutions to the same central value. Opposite outward derivatives then give matching physical derivatives. Ground-state identification requires positivity in addition to a sign bracket.

**PROVED.** In each cell use \(s\in[0,1]\), clear denominators in the *completed* differential residual, and bound \(\sum |r_n|/D\) for residual \(\sum r_n s^n/D\). Exact endpoint sums enforce continuity, with derivative matching as well for the second-order profile. For an auxiliary error \(u''+2B u'-h u=-r,\ h\ge h_0>0\), a constant barrier gives \(\|u\|_\infty\le\max(\text{boundary error},\|r\|_\infty/h_0)\). Feed coefficient uncertainty into \(F\).

## Limits

**CHECKED.** A small residual does not choose the tail branch. Its initial error and square integrability need separate proofs. The numerical table, rounding model and final bracket of the paper were not verified here. This card certifies no specific eigenvalue.

## Tried on

- **ARGUED · SU(2) (2026-12-22), no direct use yet.** If a radial reduction is proposed, test closure on the full gauge-invariant sector and persistence of a positive drift integral as the cutoff grows. A scalar positive solution in a truncated channel cannot exclude a lighter omitted state.
