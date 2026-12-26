---
name: Opposite-end matching of marginal flows
does: Bound the full trajectory mismatch from a bounded ultraviolet discrepancy and one matched infrared coupling.
use_when: The stable coordinates contract forward but the neutral coordinate can only be pinned at the far end.
kind: multiscale
field: Renormalization group
status: proved
checked: CHECKED by solving the two scalar recursions and tracking extraction losses here.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Sharp-mass-bounds-for-the-two-dimensional-O4-model-September-23-2026/paper.pdf §7.2, matched endpoint densities | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-canonical-massive-continuum-limit-of-the-two-dimensional-O3-model-October-4-2026/massive-continuum-o3.pdf §§5.6, 6.3 and 12.2, endpoint matching and kinetic sensitivity
found: 2026-12-22
---

## Statement

**PROVED.** For \(1\le j\le K\) let nonnegative numbers satisfy
\[
 u_{j-1}\le q u_j+\eta z_j+f_j,\qquad
 z_j\le a(z_{j-1}+C u_j+f_j),\qquad z_0=0,\qquad
 f_j\le F\rho^{K-j}.
\]
Assume \(a>0,\ C,\eta,F\ge0,\ 0\le q<\rho<1,\ a\rho<1\) and
\(r=aC\eta/[(\rho-q)(1-a\rho)]<1\).
Then \(u_j\le U\rho^{K-j},\ z_j\le W\rho^{K-j}\), with
\[
 U=\frac{u_K+F/(\rho-q)+a\eta F/[(\rho-q)(1-a\rho)]}{1-r},
 \qquad W=\frac{a(CU+F)}{1-a\rho}.
\]
The depth difference of two trajectories may be arbitrarily large. What matters is a common aligned segment with these estimates.

## Why it works

**CHECKED.** Divide by \(\rho^{K-j}\). The forward ratio for the shape is \(q/\rho\), the reverse ratio for the coupling is \(a\rho\). Geometric summation from opposite ends bounds the two maxima \(U_*,W_*\) by \(u_K+(\eta W_*+F)/(\rho-q)\) and \(a(CU_*+F)/(1-a\rho)\). Eliminate \(W_*\). A polynomial \(F(K)\) only requires a slightly larger exponential base at the endpoint.

**PROVED · Achieving the rate.** The O(3) improvement groups an entire symmetry orbit before Taylor expansion. After extracting the affine Hessian, the nominal \(L^{-3}\) mixed linear–quadratic spatial term is odd under inversion. Tangent reflection removes odd tangent jets. A first surviving \(L^{-4}\) term summed over \(L^2\) anchors leaves \(L^{-2}\). Choose \(\rho<L^{-2+\upsilon}\) with slack for both the shape and the free-history error. At a fixed bare offset the small size of a kinetic error no longer suffices. Compare the *raw differences* before affine extraction. The cost \(O(H_j)\) of its two derivative slots on \(O(H_j^{-2.05})\) leaves \(O(H_j^{-1.05})\), summable with room for logarithms for linearly growing \(H_j\). Keep a bulk list even for records absent on the finite torus.

## Limits

One needs existence of the shots with a common terminal parameter. No uniqueness of the shot is used. A residual \(z_0\) enters the normalized bound as \(z_0/\rho^K\). Matching just the leading bare drift can swamp the entire gain. I did not independently reconstruct the two models' weighted derivative spaces or closure theorems.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open, high priority.** At the same reference coupling on the two Wilson periods, separate the local action into the kinetic coefficient, bulk scalar, and remaining terms including winding. Test the linearized blocked map on the invariant remainder after quotienting pure gauges. A second untuned neutral direction, noncontractive remainder, or \(r\ge1\) defeats this certificate. Test the power count anew in dimension four. The spin model's \(L^2\) anchor count cannot be used there. Feed any surviving exponent to [freezing](freeze-box.md).
