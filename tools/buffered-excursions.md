---
name: Preserving a prescribed annular pairing under curve convergence
does: Pass an exact count of macroscopic excursions and their cyclic order through a non-simple loop limit.
use_when: A crossing count could change at a near tangency or when repeated visits of one curve merge.
kind: multiscale
field: Planar random clusters
status: conditional
checked: Radial stability and exponent arithmetic by hand (Codex)
source: https://hexagonmath.org/2612.08055v1 §§1.1–5, especially Lemma 2 and equation (1), pp. 3–7
found: 2026-12-26
---

## Statement

PROVED deterministic step under the following hypotheses. Take locally finite matched families of parametrized loops in the sphere. For each positive diameter threshold assume the relevant macroscopic loops can be matched with multiplicity, with uniform convergence after reparametrization up to reversal and cyclic shift, and no unmatched loops of that size. Fix $0<u<v$. Neither radial level is a local extremum value of a limiting loop. Assume all endpoints on radius $u$ of maximal excursions at radius at least $u$ reaching $v$ are physically distinct. Then the count of these excursions, their allocation to loops and circular order of endpoints stabilize. A hit of a fixed closed inner disk on the complementary arc passes to the limit.

## Why it works

CHECKED. The gap between rims enforces a positive spherical diameter. Uniform continuity on each matched loop bounds the number of traversals. Each limiting excursion goes strictly above $v$, is strictly above $u$ internally and has nearby points below $u$ outside each end. Trim a small neighborhood of each end to force a matching excursion. Conversely a subsequential extra excursion cannot collapse or swallow a loop, and an internal contact at $u$ would be a local minimum. Distinctness preserves order. Generic levels avoid the countably many extrema values obtained on rational subintervals.

PROVED application conditional on §1.1. For $j=2,3$, join separated alternating arms into $j$ contours with disjoint interiors. Connecting primal petals within each outer gap rules out two extra traversals by planar separation. This leaves consecutive endpoint pairs. Condition first on the exterior, then on this pairing and use a uniform multiple-curve hit estimate. At fixed ratio absorb the comparison constant into a small power before iterating.

## Limits

CITED, disputed as reported by the paper. Whole-plane FK convergence for $q=3$ is needed, with further chordal input for the lower bound. The asserted exponents at $\kappa=24/5$ are $33/20$ and $56/15$. I did not verify the convergence, channel costs, or uniform SLE bounds. Hausdorff convergence of images alone forgets visits.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use seen. Four-dimensional interfaces have no such circular order and no supplied convergence in this topology.
- Planar FK arm exponents for other cluster weights (2026-12-26) — ARGUED. Test uniformity as consecutive tips approach each other before iterating.
