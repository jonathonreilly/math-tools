---
name: Detecting a derived diagram by counting maps with prescribed kernels
does: Recovers a finite window of a complex of diagrams from integer counts that retain the arrows.
use_when: The same cohomology groups can be glued by inequivalent maps and one can measure kernels of precomposition.
kind: computation-to-proof
field: Homological algebra
status: proved
checked: CHECKED by hand here including the bottom extra degree in the construction, inclusion-exclusion and the invisible extension example.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Synthetic-arithmetic-cohomology-II-Comparison-to-Galois-cohomology-December-25-2026/build/main.tex#L30264-L30324 (§52, finite detection corollary, composition at L30140, diagrams at L29574)
found: 2026-12-27
---

## Statement

**PROVED in §52. CHECKED finite version.** Let \(I\) be a finite category, \(R=\mathbb Z/e\) with \(e>1\), and \(Z\) a complex of covariant \(I\)-diagrams of \(R\)-modules with finite cohomology at all vertices, concentrated in degrees \([j,l]\). Write \(P_i=R[\operatorname{Hom}_I(i,-)]\). Tests \(P\) are bounded complexes of finite sums of the \(P_i\). Suppose the vertex cohomology orders are known. For any test one can measure the order of \(\operatorname{Hom}_{D(I,R)}(P,Z)\) and of intersections of kernels of precomposition by finitely many \(P_i[-d]\to P\) for \(j\le d\le l\). These measurements determine \(Z\) up to isomorphism in the derived category, using a finite list bounded in advance by the orders and \(I,R\).

## Why it works

**CHECKED.** Enumerate tests with matching cohomology orders in the interval. For each nonzero class \(x\) at vertex \(i\) and degree \(d\) choose a representing map \(P_i[-d]\to P\). Count the maps avoiding every one of the corresponding kernels by inclusion-exclusion. A positive count means cohomology injections, hence isomorphisms on this window. Return the good truncation of that test.

Existence follows by killing cohomology of \(Z\) from degree \(l\) down through \(j-1\). At degree \(d\) map shifted representables to cycles generating cohomology and take the cone. Only degree \(d-1\) can gain classes. A group of order \(N\) needs at most \(\lfloor\log_2 N\rfloor\) generators. At each vertex multiply the preceding bound for order in degree \(d-1\) by the order of the added projectives there. This bounds every test size recursively. The final cone is acyclic in degrees \(\ge j-1\), so the accumulated test maps isomorphically in the requested range. The extra bottom step secures injectivity at \(j\).

**PROVED / CITED.** In II a finite diagram of finite groups can itself be recovered by counting homomorphisms from presented diagrams and recursively subtracting maps through nonzero kernel quotients, following Pultr and Lovász. I supplies the exact length realization on which \(\log\) of each order is measurable. II uses projective tests after recovering localization with auxiliary coefficients.

## Limits

The measurements include compositions. Over the integers the arrows \(M\to M,M[1]\), \(M=\mathbb Z/p\), given by the identity and either zero or the extension through \(\mathbb Z/p^2\), induce identical ordinary cohomology maps. The second arrows differ in the derived category. A two-term free resolution detects the difference. The algorithm does not furnish the length oracle.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27).** No use identified. Marginal probability or trace data lack exact counts of maps from a family of projective tests.
