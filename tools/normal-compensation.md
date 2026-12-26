---
name: Incompressible extension with a controlled normal scale
does: Lift changing-area rectangle maps to exact volume-preserving maps on collars or prescribed boxes.
use_when: A planar simulation must fit in a three-dimensional incompressible flow while retaining intermediate position bounds.
kind: construction
field: Geometric control
status: proved
checked: Codex checked the curl constants, neighborhood bounds and two distinct trajectory guarantees.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Prefix-Instructions-and-Incompressible-Flows-September-27-2026/manuscript.pdf §§3, 5, 6, plates, boxes and invariant planes | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Scalar-Potentials-and-Slow-Clocks-for-Forced-Fluid-Computation-September-27-2026/manuscript.pdf §§4 and 6, scalar stages and planar divergence | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Incompressible-Box-Transport-and-Finite-Computation-October-6-2026/manuscript.pdf §§3.1–3.3, affine curls and obstacle detours
found: 2026-12-26
---

## Statement

**PROVED** Let \(P_i,Q_i\) be two separately positively separated finite families of closed rational nondegenerate axis rectangles strictly in the unit square. Let \(F_i:P_i\to Q_i\) be positive diagonal affine bijections with scales \(\lambda_{i1},\lambda_{i2}\). At rational \(0<z_0<1\), a smooth divergence-free velocity compactly supported in the open space-time unit cube (one time and three space coordinates) realizes
\[
 (x,z)\mapsto(F_i(x),z_0+(z-z_0)/(\lambda_{i1}\lambda_{i2}))
\]
on a positive neighborhood of each plate. On the plate each horizontal point follows the segment between its endpoints. In unrestricted \(\mathbb R^3\), for arbitrary positive rational initial half-heights about zero, one can prescribe the same affine action on full boxes with collars, with linear horizontal center motion during deformation and half-widths between endpoint values.

## Why it works

Lift separately to different heights, deform, lower. During deformation interpolate centers and both planar widths linearly using a flat smooth progress parameter. Set \(D\) diagonal with width ratios relative to initial and third factor reciprocal to their product. The third scale is bounded by \(\prod_{j=1}^2\max(1,\lambda_{ij}^{-1})\). Thin enough collars therefore remain disjoint. For thick boxes instead use \(D_{jj}=\lambda_{ij}^s\) with \(\lambda_{i3}=1/(\lambda_{i1}\lambda_{i2})\) and heights spaced by \(4(Z+1)\) for largest endpoint half-height \(Z\).

**CHECKED** For center \(c\), \(Y=x-c,\ A=\dot D D^{-1}\), take the curl of
\(\chi[\dot c\times Y/2+(AY)\times Y/3]\).
On the unit plateau around the moving box this gives \(\dot c+AY\) since \(\mathrm{tr}\,A=0\). A margin \(\eta\) allows initial errors \(<\eta/(2\sup\|D\|)\) within a stage. For a general smooth planar velocity \(b(t,x)\) with bounded mixed derivatives one can instead use \((h'(z)b,-h(z)\operatorname{div}b)\), with smooth bounded-derivative \(h\) satisfying \(h(z_0)=0,\ h'(z_0)=1\). This gives exactly the planar flow on the invariant plane by divergence cancellation.

## Limits

The exponential interpolation need not keep each point on its endpoint segment. The plane lift by itself gives no prescribed collar. Source and target separation are separate hypotheses. Off-plate perturbations need not stay small over infinitely many iterations. The pressure and effectivity arguments were not independently audited.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no use seen. Extending a proposed block map volume-preservingly leaves the action weight to control. Test the transformed density on one conditional link before attributing any contraction to the Jacobian.
