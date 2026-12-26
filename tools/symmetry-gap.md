---
name: A second spectral gap after averaging one end
does: Cyclic signs exclude low relative modes and rotation averaging removes the remaining borderline center frequencies.
use_when: A signed response just misses integrability and one end can be averaged without changing the source.
kind: decay-and-gaps
field: Annular diffusion and conformal percolation
status: proved
checked: Codex, verified the Hessian, frequency alternatives and resonant convolution
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Pivotal-Amplitude-for-Voronoi-Percolation-from-Cardys-Formula-October-5-2026/voronoi-pivotal-amplitude.pdf §§4, 6 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Pivotal-Amplitude-for-Voronoi-Percolation-from-Cardys-Formula-October-5-2026/build/sections/03-spectrum.tex#L300
found: 2026-12-22
---

## Statement

**PROVED.** For each of two independent angle tuples use \((\theta,r)\in\mathbb R/(2\pi\mathbb Z)\times\mathcal A\), with \(\sum r_i=0,\ r_1<r_2<r_3<r_4<r_1+2\pi\). Use normalized density \(J(r)^{4/3}\) against uniform center and Euclidean volume, \(J=\prod_{i<j}|\sin((r_i-r_j)/2)|\). Sum the two Dirichlet forms
\[
 \int\left((3/32)|\partial_\theta F|^2+(3/8)|\nabla_r F|^2\right)d\mu
\]
on the product measure, domain the weighted energy closure of smooth functions with finite norm and energy. Restrict to invariance under simultaneous rotations and sign reversal under cyclic relabeling of **either** tuple. Relabeling sends the first angle of the ordered lift to the end plus \(2\pi\), then recenters. Energy is at least \(3/4\) times squared norm. After averaging the second center it is at least the full squared norm.

## Why it works

**CHECKED.** On the zero-sum hyperplane the negative log-density Hessian is
\(\frac13\sum_{i<j}\csc^2((r_i-r_j)/2)(v_i-v_j)^2\ge(4/3)|v|^2\).
**CITED** Brascamp–Lieb on convex exhaustions gives relative gap \(1/2\) with the form prefactor. Allowed frequencies are \((n,-n)\) with cost \(3n^2/16\). Relabeling shifts a center by \(\pi/2\). Unless \(n=2\bmod4\), integration over either relative coordinate kills the coefficient, so both relative gaps apply. Otherwise \(|n|\ge2\). Independent center averaging retains just zero.

For the symmetric semigroup with generator \(D\), apply this to a mild equation \(\partial_p W=DW+F_p\) with both data and forcing in the signed space and \(\|F_p\|_2=O(e^{-p})\) from fixed time. Duhamel gives \(O(e^{-3p/4})\), or \(O((1+p)e^{-p})\) after projection. Only \(D\) must commute with projection. Multiplying by \(e^{-5p/4}\) changes a borderline exponent two to a strict gain over two.

## Limits

The conclusion here is an energy and \(L^2\) estimate. Uniform kernel bounds need smoothing. I did not check the modulus equation, its regularity at collisions or the shape comparison. Averaging the signed term after taking absolute values loses the gain.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** Decompose a signed response under an allowed one-end symmetry before estimating transfer. First test whether the lightest center-neutral scalar survives. If so this projection cannot remove it. A relative boundary rotation in the planar proof has no automatic gauge analogue.
- **ARGUED · Planar arm amplitudes (2026-12-22), untested.** On a square lattice check which center frequencies survive a quarter-turn average and whether the remaining relative operator has a uniform gap.
