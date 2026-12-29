---
name: A common level curve in weakly null directions
does: Move a finite tuple on a convex level set with arbitrarily small transverse correction and control every subgradient.
use_when: Common translations preserve old constraints but the next constraint needs a new direction.
kind: construction
field: Banach space geometry
status: proved
checked: Codex checked the Baire selection, interpolation of rows and enlarged Schur complement by hand.
source: https://hexagonmath.org/2612.07536v1 §§2–3, Lemmas 3–4 and Proposition 5, pp. 3–5
found: 2026-12-27
---

## Statement

**PROVED** Let E be a separable real Banach space, f convex and 1-Lipschitz, f(a_i)=λ for i=1,…,k. Suppose V:ℝ^k→E is linear and every matrix with independently chosen rows φ_i V, φ_i∈∂f(a_i), is invertible. Given unit vectors z_m weakly tending to zero and γ,d>0, there are ‖w‖<d, τ>0 and m₀ such that for m≥m₀ there is u_m(t)=tz_m+q_m(t) on [−τ,τ], q_m(0)=0 and Lip(q_m)≤γ. Throughout the interval ‖w+u_m(t)‖<d and f(a_i+w+u_m(t))=λ. In the interior every subgradient at these points has |φ(z_m)|≤γ.

## Why it works

**CHECKED** Enlarge the compact convex row sets slightly to retain a uniform inverse bound K for every independent selection near the tuple. Interpolating supporting rows at the endpoints of each secant realizes the vector of increments as M times the displacement in V coordinates. The straight homotopy to any fixed such matrix never vanishes on a small sphere. **CITED** Brouwer degree gives a unique small correction Vv(h) for offsets h, with Lip(v)≤K in the maximum norm on coordinates.

**CHECKED** In the common level translations near zero, take the closed sets admitting one supporting row per point with evaluations ≤δ in absolute value on the tail m≥N. Weak-star compactness gives closedness, weak nullity gives a cover. Baire yields a relative open patch about w. Correct h=tz_m there. Between two times interpolate the chosen rows separately so each corrected coordinate difference is bounded by δ|t−s| after multiplication by M. Thus Lip(q_m)≤‖V‖Kδ. Both signs of the time increment now bound *every* supporting row. Choose δ small enough.

## Limits

**PROVED** For f(x)=lim ‖x−z_m‖ with limiting pair distance λ>1 the new point has last derivative >(λ−1)/2 near z_m. A small last column above it preserves regularity by the Schur complement. Summable translations give exact equidistance. **ARGUED** At λ=1 the lower derivative vanishes. I did not verify the cited spreading model and c₀ results.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no use identified. Translating all link variables in a common linear space does not preserve the plaquette constraints.
- Infinite equilateral set problem (2026-12-27) — ARGUED, for remaining spaces containing ℓ₁ check for a normalized weakly null sequence with limiting pair distance strictly above one. This particular route fails in spaces with the Schur property.
