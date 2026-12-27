---
name: Simultaneous transport by binary sums and intersections
does: Produces one pair of convex bodies respecting every permitted motion at a logarithmic-volume cost proportional to tree depth.
use_when: Local choices have good mean cost but move under many maps whose permutations preserve a common hierarchy of partitions.
kind: construction
field: Convex geometry and arithmetic cohomology
status: proved
checked: CHECKED by hand here for finite-dimensional volumes, simultaneous containment and triangular grids. The paper uses a separate capacity theory.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/The-strong-Birch-and-Swinnerton-Dyer-conjecture-for-elliptic-curves-over-Q-December-25-2026/build/main.tex#L3206-L3340 (§4, grid and passage to the root, volume lemma L2853–2886)
found: 2026-12-27
---

## Statement

**PROVED in a capacity setting. CHECKED Euclidean version.** At every leaf \(i\) of a complete binary tree of depth \(d\) put full-dimensional centrally symmetric convex bodies \(U_i\subset X,\ V_i\subset Y\) centered at zero in finite-dimensional real spaces. For any family of tree automorphisms \(g\) with linear maps \(b_g:X\to Y\) assume \(b_g U_i\subset V_{gi}\). Write \(v\) for log Lebesgue volume in the appropriate space. There are root bodies \(U,V\) built by one common choice of sum or intersection per level on both sides, satisfying all \(b_g U\subset V\) and
\[
 v(V)-v(U)\le 2^{-d}\sum_i [v(V_i)-v(U_i)]+d\dim(Y)\log2.
\]
An upper radius bound on leaves inflates by at most \(2^d\) and a common centered inner ball survives.

## Why it works

**CHECKED.** In dimension \(r\) write \(H=A\cap B\). The convolution \(1_A*1_B\) is supported on \(A+B\) with maximum \(|H|\) at zero by Brunn–Minkowski and symmetry. At \((a+b)/2\) its fiber contains \(a/2+H/2\) for \(a\in A,b\in B\). Integrate first over the support and then over its half-sized copy to get
\[
 0\le v(A+B)+v(H)-v(A)-v(B)\le2r\log2 .
\]
Average the two possible global choices at a level. The source contribution cannot increase the mean loss, while the target costs at most \(\dim Y\log2\). Choose the cheaper global operation. Every motion takes siblings to siblings and both operations preserve linear containment. Iterate. A choice made separately at each node would generally destroy the permuted containments.

**PROVED, grid trick.** Index coordinates modulo \(2^k\). A motion adds to each coordinate an integer determined by **earlier** coordinates. Read one coordinate at a time, least significant bit first. Every prefix then determines its image and successive inversion is possible. Concatenating \(l\) strings of \(m\) coordinates costs depth \(kml\), independent of the number of motions. For rounded translations of continuous cells one needs a bound valid for every receiving placement in the rounded cell.

**CITED.** §4 uses *Cohomology II* [III] §4 for capacities and rank in place of dimension. In that setting imposing conditions costs at most twice as much per level by imposing the two child conditions successively. The mean log-volume price divided by \(N\) is negligible if \(d\,r_Y=o(N)\). Transport errors separately need the factor \(2^d\), and summing \(M\) maps can cost another \(M\).

## Limits

**CHECKED.** A non-hierarchical permutation can split a sibling pair. The result bounds a log-volume difference only. It does not preserve the shape of each leaf or give a uniform bound when effective dimension diverges with resolution.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), untested.** Use translated sets of linear boundary observables on a dyadic spatial grid to test one comparison simultaneously over seam positions. First compute target dimension times depth in the physical normalization. Full link-coordinate spaces already diverge in the cutoff, and the pressure tolerance is absolute. A bounded effective space and a bound for its discarded directions are needed. This combinatorial step is group-blind.
