---
name: Repeated short stirring with a heat reset
does: Convert separated orbit alternatives into a fixed velocity threshold despite positive diffusivity.
use_when: A fresh test pulse can be made narrow, a finite orbit segment traversed quickly and old mass allowed to diffuse.
kind: comparison
field: Advection–diffusion
status: proved
checked: Codex checked the Hessian bound, split heat estimate, old-mass argument and viscosity rescaling.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Velocity-Field-Detection-of-Computation-in-Forced-Navier-Stokes-Flows-September-27-2026/manuscript.pdf §3, injection, stirring and waiting theorem, especially §§3.2–3.3 | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Scalar-Potentials-and-Slow-Clocks-for-Forced-Fluid-Computation-September-27-2026/manuscript.pdf §7, velocity threshold application
found: 2026-12-26
---

## Statement

**PROVED** Let \(V(s,Y)\) be effective smooth divergence-free on the unit two-torus, one-periodic in \(s\) and zero near integer phases, with effective uniform mixed derivative bounds. Let \(\Psi_s\) be its flow from phase zero, \(p\) computable, \(E\) open, \(d=1/32\) or \(1/16\). For any positive computable viscosity a smooth prescribed force on the unit three-torus yields a smooth zero-data solution with \(u_3\ge0\). An integer-phase visit \(\Psi_k(p)\in E,\ k\ge0\), implies \(u_3>1/2\) somewhere over \(E\). If \(\operatorname{dist}(\Psi_s(p),E)\ge2d\) for every \(s\ge0\), then \(u_3<1/2\) everywhere over \(E\) for all time. The same force works independently of \(E\).

## Why it works

At viscosity one use \(u=(a,w)\) independent of the third coordinate with \(w_t+a\cdot\nabla w=\Delta w+h\). Prescribe \((a_t+a\cdot\nabla a-\Delta a,h)\). Choose integer \(L\ge1\) bounding the first two spatial derivatives of \(V\) in operator norm, \(R=4^L\), and \(0\le g\le1\) smooth supported in the unit square about zero of half-width one, equal to one near zero, first two derivative norms \(\le C,\ C\ge1\). Set
\[
 b_n=10^{-6}(2R)^{-n},\quad D_n=2Cb_n^{-2}(1+nL)R^{3n},\quad \delta_n=[100(1+D_n)]^{-1}.
\]
At time \(2n,\ n\ge1\), inject \(g((Y-p)/b_n)\) by a smooth flat nonnegative unit-integral time pulse over \(\delta_n\) with no flow. Run \(n\) periods of \(V\) at speed \(n/\delta_n\) over another \(\delta_n\), then wait for the next block.

**CHECKED** Variational equations forward and backward bound derivatives by \(R^n,nLR^{3n}\). Thus the transported inviscid bump has Laplacian bounded by \(D_n\), radius at most \(\sqrt2 b_nR^n<d\), and diffusion changes its height by at most \(2\delta_nD_n<1/50\) by comparison. Old plus new mass is bounded by \(M=\sum4b_n^2<10^{-11}\). The heat kernel is \(\le H=10^9\) at distance \(\ge d\) or after time one. Indeed for \(0<t\le1\) split each Gaussian in half, use \(t^{-1}e^{-d^2/(8t)}\le8/d^2\) and bound the remaining lattice sum by \(1+8\sum j e^{-j/32}<10^4\). At one drop the distance factor and propagate the supremum. Old mass therefore contributes at most \(HM\) after a wait. During the next wait use this same bound on the separated reference and preserve the height error, giving \(2HM+1/50<1/2\). A hit instead sees height at least \(1-1/50\). For general \(\nu\) use \((\nu a(\nu t),w(\nu t))\) and force factors \(\nu^2,\nu\).

## Limits

No conclusion in the intermediate case. Stirring speeds can diverge and waits disperse mass without removing its mean. I did not rebuild the scalar existence argument. The second paper **CITED** this theorem and checked the strip separation for its processor.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), failed as a reset mechanism. One could separate old and new transfer insertions by collars, but the required uniform suppression of centered old data would already demand a mixing estimate. The heat bound also leaves the constant mode intact.
