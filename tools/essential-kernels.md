---
name: Exhausting a space by kernels on unused coordinates
does: Preserves an essential span under path-dependent exclusions and detects a vanishing invariant by selecting one kernel from each fresh family.
use_when: Tests within a family overlap, tests in separate families commute, and each external operation excludes different tests.
kind: local-to-global
field: Arithmetic cohomology and dimension theory
status: proved
checked: CHECKED by hand here, including existence, the half-gain exhaustion and the order of quantifiers. The path rigidity theorem and analytic probe construction are inputs.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/The-strong-Birch-and-Swinnerton-Dyer-conjecture-for-elliptic-curves-over-Q-December-25-2026/build/main.tex#L8690-L8919 (§15, essential joins, successive quotients and a common test for rational disks)
found: 2026-12-27
---

## Statement

**PROVED, abstract core.** Work with a complete lattice of closed subspaces of \(W\) having finite nonnegative strictly increasing rank, zero at 0, continuous under increasing sequential joins and satisfying
\(r(A\vee B)+r(A\cap B)=r(A)+r(B)\).
For uncountably many families \(F\) with positive-measure parameter spaces let \(K_{F,a}\subset W\) be closed subspaces. Form the least closed \(J_F\) containing \(K_{F,a}\) almost everywhere in its family and the least \(Z\) containing \(J_F\) for all but countably many families.

These minima exist. After removing the exceptions one may remove any further countable set of families and a null set within each remaining family without changing the closed join \(Z\). A finite or countable sequence with at most one kernel per family has closed join \(Z\) and its partial joins \(L_j\) have ranks tending to \(r(Z)\). If \(Z=W\), \(r(W/L_j)=r(W)-r(L_j)\), and each fresh choice induces an injection
\(M(W/L_j)\hookrightarrow M(W/L_{j+1})\)
with faithful nonnegative length tending to zero as quotient rank tends to zero, then \(M(W)=0\). Include \(M(0)=0\) for termination.

## Why it works

**CHECKED.** For either minimum, intersect a sequence of admissible subspaces approaching the infimal rank. Countable unions preserve the allowed exceptional class. Strictness after intersecting with any competitor gives leastness. This proves robustness to further removals. At each step take at least half the supremal rank gain among unused families, stopping at zero. If the limiting join \(L\) is proper in \(Z\), robustness supplies a kernel \(K\) outside \(L\) from a family never used. Its gain at every step is at least \(r(K)-r(K\cap L)>0\), impossible since total rank is finite. The injections then force vanishing.

**PROVED, disk variant.** For countably many rational disks choose a single family and then a placement avoiding all their exceptions. Suppose for this placement \(r(K(D))\ge b(1-\nu(D))\), \(b>0\), with one positive locally finite measure. If nonzero \(Z(D)\) implies \(Z(D)=W\) and the injections work on every subdisk, each point with atom below one has a regular neighborhood. Indeed choose a sufficiently small rational disk containing it in its interior. Finite total mass leaves only finitely many atoms of size at least one. For finitely many entries impose this for each measure.

**CITED / PROVED.** The nonzero-to-full implication is additional. The paper uses *Cohomology II* [III], Cor. 4.11 and Thm. 26.6, with path invariance and positive-rank tests negligible modulo \(Z\) off every prescribed finite set of axes. Different paths may discard different families because the essential join is unchanged. §4 supplies [transport](binary-transport.md), §§13–14 disjoint probes, §3 [detection](tail-obstruction.md) and curvature, and [IV] the disk Euler comparison.

## Limits

**CHECKED.** Repeated copies of a proper line in a plane have positive essential join without fullness. Invariance under the identity is insufficient. Intersecting uncountably many full-measure placement sets can leave nothing. The disk argument uses a countable basis first and genuine control on subdisks second.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), untested.** Try kernels of boundary responses supported on separate auxiliary coordinates. The first tests are commuting descent after quotient and a uniform positive rank gain away from used coordinates. A fixed finite torus cannot supply uncountably many disjoint physical supports. Repeating the same direction gives the line counterexample. No direct scalar estimate follows.
