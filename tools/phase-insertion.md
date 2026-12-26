---
name: Inserting a curved graph in a fixed phase class
does: Realize an arbitrary elliptic germ by changing a spherical cutoff within its transition annulus.
use_when: A theorem allows flexible continuations and can use frequencies anywhere in their transition region.
kind: construction
field: Fourier restriction
status: proved
checked: Codex checked the two-jet matching, cutoff range and permitted frequency labels in the companion theorem.
source: [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Diagonal-Fourier-extension-for-positively-curved-surfaces-in-three-dimensions-September-24-2026/Diagonal-Fourier-extension-for-positively-curved-surfaces-in-three-dimensions-September-24-2026.pdf) §3, insertion of an elliptic graph [TeX lines 37–124](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Diagonal-Fourier-extension-for-positively-curved-surfaces-in-three-dimensions-September-24-2026/build/sections/02-packets.tex#L37-L124) | [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Elliptic-capacity-propagation-and-Fourier-restriction-to-the-sphere-September-24-2026/Elliptic-capacity-propagation-and-Fourier-restriction-to-the-sphere-September-24-2026.pdf) §6, the phase, packet frame and admissible families [TeX lines 15–43](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Elliptic-capacity-propagation-and-Fourier-restriction-to-the-sphere-September-24-2026/build/sections/05-packets.tex#L15-L43)
found: 2026-12-22
---

## Statement

PROVED. For any smooth real graph germ over $\mathbb R^2$ with positive definite Hessian there is an invertible affine change of ambient coordinates carrying it locally onto a graph of
$$
 \phi=Q+\zeta(q-Q),\qquad q=-\sqrt{1-|\xi|^2},\qquad Q=-1+|\xi|^2/2 .
$$
Here $0\le\zeta\le1$ is smooth, one on $B(0,\rho)$, compactly supported in $B(0,2\rho)$, $2\rho<1$. Extend the correction by zero. The Hessian is uniformly positive definite and bounded and all higher derivatives are bounded. The inserted open set lies in the annulus. All choices precede the packet scales.

## Why it works

CHECKED. Use an initial cutoff $\zeta_0$ with a plateau of value $1/2$ near a point $a$ in the annulus. The order-four remainder $q-Q$ changes the initial Hessian by $O(\rho^2)$ after cutoff. Fix $\rho$. For target Hessian $H$ and initial Hessian $B$ at $a$, precompose the target with $H^{-1/2}B^{1/2}(\xi-a)$ in centered coordinates. Add an affine height to match value and gradient. The difference now vanishes through second order.

Cut that difference off at radius $\epsilon$ around $a$, keeping it on the inner half. The correction $R$ costs $O(\epsilon^{3-j})$ at orders $j\le2$, preserving convexity. On a fixed smaller plateau $q-Q$ has a strictly positive lower bound. Put $\zeta=\zeta_0+R/(q-Q)$ there, unchanged elsewhere. For sufficiently small $\epsilon$ the quotient costs less than $1/4$.

## Limits

The permission to use the annulus is essential. The [packet estimate](masked-packets.md) allows it for a fixed continuation. A theorem about data on the spherical patch alone would not transfer. Radial cutoffs, indefinite Hessians and constants uniform over the inserted germs are outside this statement. I did not verify the subsequent global extension theorem independently.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no direct use. A local change in a plaquette action can change the measure throughout a growing volume. Check uniformity in volume before importing an estimate under a changed action.
- Restriction for more general phase classes — ARGUED, untested. Check whether the allowed perturbations have an open plateau and permit matching the full two-jet.
