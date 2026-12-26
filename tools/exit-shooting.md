---
name: First-exit degree for several running couplings
does: Tune several marginal parameters exactly even if most trajectories leave the controlled regime early.
use_when: A continuous shooting map is defined only up to a barrier and normalized errors expand outwards.
kind: construction
field: Comparison of lattice regulators
status: proved
checked: CHECKED vertex crossings and the boundary homotopy here. Model-dependent continuity is an input.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exact-mass-asymptotics-for-the-two-dimensional-O4-lattice-model-October-5-2026/exact-mass-o4.pdf §9.2, four-parameter shooting
found: 2026-12-22
---

## Statement

**PROVED.** Let \(x\) range over the closed radius \(D+C+1\) ball in \(\mathbb R^m,\ m\ge1,\ D>0,\ C\ge0\). Suppose \(z_0(x)\) is continuous and \(|z_0-x|\le C\). For \(0\le h<N\), assume \(z_{h+1}\) is defined continuously up to and including the first attempted exit, i.e. on the closed set where \(|z_j|\le D\) for \(0\le j\le h\). There suppose
\[
 |z_{h+1}-\rho^{-1}z_h|\le e<(\rho^{-1}-1)D,\qquad 0<\rho<1.
\]
Then some trajectory has all \(|z_j|<D\) and \(z_N=0\). For \(z_h=\rho^{-h}\lambda_{N-h}\), this gives \(|\lambda_j|\le D\rho^{N-j}\) and exact terminal matching.

## Why it works

**CHECKED.** If no such trajectory exists, assign a direction to each parameter. Use the initial direction when already outside, the direction at the first sphere hit of the polygonal path otherwise, or the terminal direction if it never hits. At a vertex on the barrier,
\[
 z_h\cdot(z_{h+1}-z_h)\ge D[(\rho^{-1}-1)D-e]>0.
\]
Hence the next edge points strictly out and no tangent bounce can make the first hit jump. In an edge starting inside, the positive exit root varies continuously. At the terminal vertex both definitions agree. On the initial parameter sphere the straight interpolation to \(x\) misses zero by the initial error bound. This would extend a degree-one map to the ball, contrary to the no-retraction theorem (**CITED** standard topology).

The paper uses independent spatial and temporal kinetic discrepancies for both the quaternion and the auxiliary circle fields. The initial parameters are recovered by product and ratio, then two linear solves. Take the barrier large before making the relative error small. Exact matching removes an unbounded direct term that a small coefficient times a supremum would not control.

## Limits

A continuous terminal map on the surviving shots alone is insufficient. One needs continuity up to the attempted output and room inside all other bounds at that step. I did not prove the Brownian initialization or the uniform estimates feeding the barrier.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** Try matching multiple kinetic probes only if the physical regulator family has enough adjustable parameters. Compute the rank of the initial response map first. A one-parameter isotropic Wilson path cannot in general tune two independent residuals. Tuning an enlarged action still requires a proof that its limit serves the specified family.
