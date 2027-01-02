---
name: Surface-order midpoint error by diagonal chains
does: Makes the summed midpoint error little-o of the mesh for a merely continuous convex test, even on an arbitrary subset of interior cubes.
use_when: A first boundary coefficient must survive quadrature without a bounded Hessian.
kind: bound
field: Lattice quadrature
status: proved
checked: Codex checked the factor one quarter and the endpoint count
source: https://arxiv.org/pdf/2612.36819v1 §5.4, Lemma 5.9 and (5.16)–(5.19), pp. 25–28
found: 2026-12-28
---

## Statement

PROVED, adapting the earlier telescoping proof cited in Lemma 5.9. Let \(P\) be a fixed compact full-dimensional polytope in \(\mathbb R^n\), \(f\) continuous convex on \(P\), \(\omega\) its sup-norm modulus of continuity in space, \(h=1/k\), \(k\ge1\) integral. For any subset \(A\) of centers \(a\in h\mathbb Z^n\) whose closed side-\(h\) cubes \(C_a\) lie in \(P\),
\[
 0\le\sum_{a\in A}\left(\int_{C_a} f-h^n f(a)\right)
 \le C(P,n) h\,\omega(h)=o(h).
\]

## Why it works

CHECKED. Jensen lets one enlarge to all interior cubes. There are \(O_P(h^{1-n})\) centers within sup-norm distance \(h\) of the boundary, each costing at most \(h^n\omega(h)\). Elsewhere set \(H(u)=f(a+u)+f(a-u)-2f(a)\). By symmetry the normalized error is half the average of \(H\). Convexity and \(H(0)=0\) bound this by \(\tfrac14\sum_{v\in\{\pm h\}^n}H(v)\). Along each maximal lattice chain of deep centers with step \(v\), the second differences telescope to two end increments costing at most \(2\omega(h)\). Starts lie within \(2h\) of the boundary, so their disjoint cubes have volume \(O_P(h)\) in total.

## Limits

The dimension cost includes all \(2^n\) directions. A truncated boundary cube need not have its center as barycenter. Uniform use on varying data needs uniform boundary-layer volume and a common modulus. I did not check the general geometric convergence theorem.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. No direct use. A link per variable makes the dimension grow with the cutoff. A fixed-rank convex holonomy quadrature would need a mesh-independent modulus before this saves even one power.
