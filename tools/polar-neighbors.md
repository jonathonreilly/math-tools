---
name: Certify a spherical cover by a closed list of polar neighbors
does: Turns a permutation-symmetric covering bound into rational local checks on a small outer polytope.
use_when: A search returns good spherical orbits and a possibly incomplete vertex enumeration.
kind: computation-to-proof
field: Convex geometry
status: proved
checked: CHECKED by Codex for rounding direction, cone splitting and the missing-vertex contradiction. The numerical certificates for dimensions 7–15 were not run.
source: https://doi.org/10.5281/zenodo.25652717 pp. 3–6 Theorem 1 and Lemmas 1–5
found: 2026-12-26
---

## Statement

PROVED. For \(d\ge2\) take all permutations and global negatives of finitely many nonzero integer vectors \(v_j\), normalized to the unit sphere. Let \(S,R_j\) be positive integers with \(R_j^2\ge S^2\|v_j\|^2\). Use the chamber \(x_1\ge\cdots\ge x_d,\ \sum x_i\ge0\). Intersect it with \(S x\cdot(\pm v_j)^\downarrow\le R_j\) for each sign, sorting in descending order. Write the result \(P=\{Ax\le b\}\).

Require nonnegative multipliers yielding \(e_1,-e_d\) as combinations of rows of \(A\). Take a finite nonempty feasible list \(V\). For each \(v\in V\) require active rows of rank \(d\), and generators \(u\ne0\) spanning the tangent cone \(A_{\rm active}u\le0\) by nonnegative combinations. For each generator check that
\[
v+u\min_{A_j u>0}(b_j-A_j v)/(A_j u)
\]
exists with positive step and belongs to \(V\). Then the covering radius \(r\) satisfies \(\cos^2 r\ge1/\max_{v\in V}\|v\|^2\).

## Why it works

CHECKED. Sorting maximizes a dot product over each orbit. Rounding outwards enlarges the polar, and the multipliers bound its extreme coordinates, hence all coordinates. If a vertex is missing, the sum of its active normals uniquely exposes it. At the best listed point for that objective, the direction to the missing vertex is in the cone, so one generator improves the objective. Its listed endpoint contradicts maximality. Maximize the squared radius at vertices and take the reciprocal by polar duality.

For independent active rows \(B\) use columns \(u_i\) of \(-B^{-1}\). For one extra inequality \(c\cdot u\le0\), retain \(s_i=c\cdot u_i\le0\) rays and add \(-s_j u_i+s_i u_j\) for \(s_i>0>s_j\). Distribute each positive contribution proportionally over negative contributions, retaining unused negative rays. This proves generation, closing the check even at these degenerate vertices.

## Limits

More extra rows need a separate generator argument or repeated cone intersections. Two extreme-coordinate bounds rely on full sorting. The paper's actual covers are computer-assisted. The geometric implication for constant-width bodies is CITED.

## Tried on

- Yang–Mills (2026-12-26), ARGUED, no direct estimate. A fixed-dimensional invariant relaxation might admit this audit, but growing boundary dimension and missing permutation symmetry defeat the reduction.
- X-ray conjecture for convex bodies (2026-12-26), CITED, worked for improved bounds on the constant-width subclass. First check the strict threshold \(\max\|v\|^2<2d/(d-1)\). Equality gives no strict margin.
