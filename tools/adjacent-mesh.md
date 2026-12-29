---
name: Simultaneous incidence bounds on adjacent mesh refinements
does: Converts a local weighted area bound into uniform intersection bounds for dyadic triangulations and their consecutive overlays.
use_when: A degree or filling argument must compare every pair of successive meshes without paying for the number of scales.
kind: multiscale
field: Convex geometry
status: proved
checked: Codex checked scaling in the projection integral and the bounded dependency argument by hand.
source: https://doi.org/10.5281/zenodo.25647656 §4, Lemma 10, pp. 6–7 and application in §§6–7.
found: 2026-12-26
---

## Statement

PROVED. Let \(X\subset\mathbb R^n\) be a full-dimensional convex polytope, \(1\le k\le n-2\). Give its \(k\)-faces nonnegative weights \(w_F\) with \(\sum_F w_F\mathcal H^k(F\cap B(x,r))\le Mr^k\) for all balls, \(M>0\). There exist \(C,N\) depending only on \(n\) such that for every finite depth \(I\ge1\), with \(r_i=2^{-i}C\operatorname{diam}X\), one can triangulate space at levels \(0,\ldots,I\) with simplex diameters at most \(Cr_i\). The coarsest mesh contains \(X\) inside one simplex. Meshes and consecutive common refinements are locally finite, transverse to faces and have at most \(N\) facets per cell. The overlay splits each parent simplex into at most \(N\) same-dimensional pieces. Every \((n-k)\)-cell in these meshes or overlays meets faces of total weight at most \(CM\).

## Why it works

PROVED. Independently perturb vertices of scaled standard lattice triangulations by small fixed fractions of the mesh. For a candidate pair of simplices of codimensions \(a+b=k\), separate the shape variables from one translation per simplex. Count incidences by projecting each face onto the two normal spaces together.

CHECKED. For comparable radii \(r,r/2\) the translation fibres cost \(O_n(r^{2n-k})\), weighted area \(O_n(Mr^k)\), normalized densities after integrating relative positions \(O_n(r^{-2n})\). Thus expected cost is \(O_n(M)\). A bad event uses at most \(2n+2\) vertices, each in only boundedly many relevant pairs, since comparisons are consecutive. Markov and the symmetric local lemma allow one constant across all scales. Only finitely many events near \(X\) matter.

## Limits

No simultaneous bound for arbitrary distant overlays. The paper uses separate small-chain fillings to conserve degree. I did not audit every orientation and filling estimate.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, untested. For a proposed sparse set of bad plaquettes in four dimensions check the \(k=2\) area bound in every ball first. A fixed positive density in lattice units costs order \(r^4\) instead of \(r^2\) for large lattice radii. The mesh choice alone cannot produce suppression.
- Gromov's average normal angle question for simple polytopes (2026-12-26) — ARGUED, open. Test whether the incidence budget survives the weighting needed for an average instead of a minimum.
