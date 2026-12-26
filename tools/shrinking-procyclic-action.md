---
name: Shrinking actions and detecting a residual kernel
does: Convert congruences for finite actions and a section rank bound into a short series of procyclic quotients.
use_when: After splitting one quotient the kernel has lost the original counting hypothesis.
kind: rigidity
field: Profinite groups
status: proved
checked: Codex checked the shared quotient degrees, the graph count and the nonzero p-adic limit.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cyclic-Length-and-Chromatic-Fixed-Point-Loss-September-24-2026/Cyclic-Length-and-Chromatic-Fixed-Point-Loss-September-24-2026.pdf §5.1–5.3, shrinking an action and detecting the kernel
found: 2026-12-26
---

## Statement

PROVED. Let $\Gamma$ be a finitely generated pro-p group. Suppose every finite continuous quotient of every closed subgroup needs at most l generators, $|\mathrm{Hom}_{cts}(\Gamma,F)|/|F|\in\mathbb Z_{(p)}$ for every finite group F, and for every open U, finite continuous U-set X and $h\ge0$,
$$
 p^{h+1}\mid\sum_{V\le_o U,\,[U:V]=p^h} (|X^V|-|X|).
$$
Then $\Gamma=K_0\trianglerighteq\cdots\trianglerighteq K_t=1$ for $t\le l$ with closed subgroups and consecutive quotients $\mathbb Z_p$. Every finite quotient consequently has a subnormal series of at most l cyclic factors.

## Why it works

PROVED. For nontrivial $\Gamma$, test $F=C_{p^r}$. Finite abelianization would bound the numerator as r grows. A finitely generated infinite abelian pro-p group maps onto $\mathbb Z_p$. Split the epimorphism by lifting 1. Maintain the rank bound and subgroup congruences on $K\times\mathbb Z_p^d$. Given $K=N\rtimes_\alpha\mathbb Z_p$, restrict the acting factor to $p^s\mathbb Z_p$. This open subgroup inherits both conditions.

CHECKED. For a test of index m in the desired $N\times\mathbb Z_p^{d+1}$ take $M\ge\max(m,m|X|,mp^h)$. Intersect kernels of all maps $N\to S_M$ to obtain a characteristic open O (finite generation follows by compactness of generating tuples). For large s the action on $N/O$ dies. All actions of degree ≤ M on either group now factor through the same $(N/O)\times(C_{p^a})^{d+1}$, $p^a\ge M$. The three degrees cover cosets, the induced X-set and every subgroup counted. Regular actions cover arbitrary finite quotients one at a time.

When $d\ge1$ and $K\ne1$, count subgroups of index $p^h$ projecting onto K. On $F=K/\Phi(K)$, the elementary abelian Frattini quotient, choose a virtual F-set with fixed counts D at F and zero on proper subgroups. Solve the triangular fixed-count system on coset sets over the rationals and clear denominators. A proper closed subgroup misses F by a maximal subgroup test in a finite quotient. Inflation and the congruence thus force $Dc_h\equiv0\bmod p^{h+1}$ for this count.

CHECKED. Alternatively each subgroup is specified by $V=H\cap K\trianglelefteq_o K$, its projection W to $A=\mathbb Z_p^d$ and an actual surjection $W\to K/V$. Thus
$$
 c_h=\sum_{[K:V]=p^i,\ i\le h,\ V\trianglelefteq_o K}a_{h-i}(d)|\mathrm{Sur}_{cts}(A,K/V)|,\qquad
 \sum a_j(d)t^j=\prod_{u=0}^{d-1}(1-p^ut)^{-1}.
$$
Project lattices to the first coordinate. Index $p^b$ in the remaining coordinates gives $p^b$ lifts, proving the product by induction. Removing $(1-t)^{-1}$ leaves coefficients divisible by $p^j$, so $a_j\to\prod_{u=1}^{d-1}(1-p^u)^{-1}$ p-adically. Finite abelianization would leave finitely many terms, with positive integer total multiplicity including $V=K$. This contradicts $c_h\to0$. Split again. A nontrivial K forces an elementary abelian quotient of rank $d+1$, so the procedure stops.

## Limits

The common quotient depends on M. No uniform action trivialization follows. The initial homomorphism count is used just once. I did not check the entire telescopic construction supplying these inputs.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) · No direct use. A lattice refinement needs estimates simultaneous over a growing family of tests. Agreement at each fixed permutation degree has no such uniformity.
