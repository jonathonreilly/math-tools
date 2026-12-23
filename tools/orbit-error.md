---
name: Correcting a current by projection onto an orbit
does: Keep the measured curvature component of a current while making the current small near an orbit.
use_when: A calibration is exact only on a preferred orbit.
kind: bound
field: Geometric analysis
status: proved
checked: none
source: [M23:39–68](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-exact-Yamabe-invariant-of-an-exotic-four-sphere-December-4-2026/build/main.tex#L39-L68) and [Methods L296–304](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L296-L304) [E-calibration, current and estimate](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-exact-Yamabe-invariant-of-an-exotic-four-sphere-December-4-2026/build/E-calibration.tex#L146-L219)
found: 2026-12-19
---

## Statement

Let a Hermitian bundle over an almost complex manifold have a parallel skew form $\Omega$ valued in a line bundle $K$ with $F_K^{0,2}=0$. In a unitary model fiber take a compact smooth orbit $\mathcal O$ preserved by parallel transport, with $\Omega(u,T_u\mathcal O)=0$. Choose an equivariant tubular nearest-point projection $\Pi$ and invariant smooth cutoff $\chi$ supported there and equal to one near the orbit. For any smooth section $v$, put $\alpha=\Omega(v,\nabla v)$ and $\gamma=\alpha-\nabla^K(\chi(v)\Omega(\Pi v,v))$, extending the correction by zero. Then $(d^{\nabla^K}\gamma)^{0,2}=(d^{\nabla^K}\alpha)^{0,2}$ and $|\gamma|\le C\,\mathrm{dist}(v,\mathcal O)|\nabla v|$ uniformly for fixed fiber geometry and cutoff.

## Why it works

The second derivative adds only curvature in the line bundle. With $w=v-\Pi v$ the corrected current near the orbit is $\Omega(w,\nabla v)-\Omega(\nabla\Pi v,w)$, since the projected derivative is tangent. Elsewhere the distance is bounded below and eventually comparable to $|v|$. In an integration by parts this replaces an error linear in the derivative by a product absorbable in the two squared deviations.

## Limits

A nonzero curvature component adds an uncontrolled term. Boundary flux and transition regions must still be estimated with compatible identifications. Multiply per-sheet errors by the cover degree before absorption.

## Tried on

- Yang–Mills mass gap (2026-12-19): Failed as a standalone local argument. Changes of order $k^{-1/2}$ at $k$ faces yield order-one total square.
