---
name: Moving-bin comparison by conditional steering
does: Lower ellipticity away from a shrinking boundary controls distant bin masses relative to the first positive bin by a fixed power.
use_when: Absolute Gaussian tails are too crude because the reference boundary layer itself has vanishing probability.
kind: concentration
field: Stochastic boundary layers
status: proved
checked: CHECKED by Codex — checked the moving-boundary stopping event, short-time case and dyadic induction. Did not verify ellipticity of the paper’s force process.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Microscopic-jamming-in-the-negative-spherical-perceptron-September-24-2026/build/main.tex#L6761-L6905 §9, martingale bin comparison
found: 2026-12-22
---

## Statement

**PROVED.** Let \(Z\) be a nonnegative continuous martingale on a deterministic finite interval \([0,T]\), \(dZ_t=\sigma_t dW_t,\ |\sigma_t|\le1\). For every \(a>0\) assume \(|\sigma_t|\ge c_a>0\) when \(Z_t\ge a\sqrt{T-t}\). Assume a positive continuous density on \((0,\infty)\) at every interior time, allowing mass at zero. Put
\[
 M_j(u)=P(j\sqrt u\le Z_{T-u}\le(j+1)\sqrt u).
\]
There exist \(u_0\in(0,T),C,P_0<\infty\) depending on the process and ellipticity constants with \(M_j(u)\le Cj^{P_0}M_1(u)\) for integers \(j\ge2,\ 0<u\le u_0\). No Markov hypothesis.

## Why it works

**PROVED.** Restart the Brownian time change after a stopping time and scale remaining time to 1. For a reduction by \(\rho\in[\sqrt2,2]\), steer from \([1,2]\) to \(1.5/\sqrt\rho\) by Brownian time \(c_{1/2}^2(1-1/\sqrt2)/2\) and stay there through Brownian time \(1/2\), within a tube of radius \(1/16\). A first exit from \((1/2,3)\) is impossible on the tube, so the lower clock bound applies. Compactness of these guiding paths gives fixed positive success probability. Iterating over logarithmically many steps costs a power of the ratio.

**CHECKED.** At remaining time \(u_a=\min(j^2u,u_0)\) the target upper edge in ancestor units is at most \(1.5\) in the uncapped case. A path starting below \(1.5\sqrt{u_a}\) and reaching bin \(j\) must first meet \(1.5\sqrt{\text{remaining time}}\). Count that hitting event and steer from it to bin one, without conditioning on subsequent success. For a remaining ratio below \(\sqrt2\), a tube about the constant 1.5 suffices. Starts between 1.5 and fixed \(J\) cost a larger constant. Ancestor bins \(i\ge J\) need a displacement of order \(i\sqrt{u_a}\), so the earlier-slab induction costs a multiple of \(\sum_{i\ge J} i^{P_0}e^{-c i^2}\). Choose the power first and \(J\) large to absorb this term. For \(j^2u\ge u_0\) steer directly from bin one at \(u_0\). Positive continuity gives the starting bound on \([u_0/2,u_0]\).

## Limits

**CHECKED.** Constants can depend badly on the lower clock bounds. The result compares masses, without asserting a limiting power or a density at zero.

## Tried on

- **ARGUED · SU(2) (2026-12-22), untested.** Consider a nonnegative conditional expectation of a flux event along a progressive reveal. First test whether its quadratic variation can vanish while the martingale lies above the moving boundary. A plateau or jumps without a continuous embedding invalidate this version. No uniform clock was found.
- **ARGUED · [Hard-sphere jamming exponents](https://arxiv.org/abs/1411.3975) (2026-12-22), untested.** In finite dimensions separate localized buckling contacts from extended ones. For a proposed continuous reveal of an extended contact force, first check for a lower clock bound just above the vanishing force scale. A finite-probability family of frozen forces there would defeat the comparison.
