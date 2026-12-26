---
name: Boundary bounds from the constant term of a fan sum
does: Turn an exact lattice shell count into a strict boundary bound by convexity at one vertex.
use_when: An integral gauge is linear on unimodular cones and shell cardinalities grow exactly linearly.
kind: bound
field: Lattice geometry
status: proved
checked: Codex by hand, shell exhaustion, constant terms and strict convexity at a ray
source: https://arxiv.org/pdf/2612.40751v1, §4, Lemmas 4.1–4.5, Thms. 4.7–4.10, pp. 7–10
found: 2026-12-26
---

## Statement

PROVED. Let P be a full-dimensional convex rational polygon with a polynomial Ehrhart function and exactly one interior lattice point, translated to zero. In a complete unimodular fan containing all vertex rays write a_i for cyclic primitive rays with det(a_i,a_{i+1})=1, m for their number and c_i for the gauge of a_i, i.e. the least t>0 with a_i∈tP. The boundary lattice count satisfies
$$b=3m-\sum_i(c_{i-1}+c_{i+1})/c_i<12.$$
Thus b≤11.

## Why it works

CITED. Polynomiality gives count 1+bt(t+1)/2 and boundary bt. CHECKED. Successive differences equal the entire outer boundary, so no lattice point has nonintegral gauge. At z=exp(−s), summing z to the gauge over nonzero lattice sites gives bz/(1−z)². The fan counts the same sites by Σ_i(g_i+g_i g_{i+1}) with g_i=1/(exp(c_i s)−1). The ray contributes constant −½, the open sector ¼+(c_i/c_{i+1}+c_{i+1}/c_i)/12, the shell sum −b/12. Equating gives the formula.

CITED. The smooth complete fan identity gives Σλ_i=3m−12 for a_{i−1}+a_{i+1}=λ_i a_i. CHECKED. Convex homogeneity gives λ_i c_i≤c_{i−1}+c_{i+1}, automatic for λ_i≤0. At a vertex ray equality would put a vertex strictly between the two adjacent normalized points. This saves a strict unit after integrality.

## Limits

Multiple interior points destroy shell exhaustion. I did not rebuild the cited fan identity or prove attainability of 11.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use. Cancellation of the most divergent coefficient is insufficient without an exact shell identity for the finite part. Untested.
