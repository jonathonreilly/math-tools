---
name: Four functions from constant meet and join sets
does: Promote a family of local mass inequalities to association and stochastic domination on nondistributive lattices.
use_when: Many distinct pairs share both their meet and join, invalidating a pointwise FKG test.
kind: local-to-global
field: Lattice theory
status: proved
checked: CHECKED by Codex by testing the two-point merge, the endpoint exception and the pentagon obstruction.
source: https://arxiv.org/pdf/2612.36052v1 Theorems A–C, §§3–5, pp. 9–21, especially Lemma 5.6 for the two-weight condition
found: 2026-12-26
---

## Statement

PROVED. Let $L$ be finite congruence-uniform, equivalently obtainable from a singleton by interval doublings. In a doubling replace each point in the chosen interval by two ordered copies, comparing two interval fibers coordinatewise and otherwise retaining the old strict comparisons between distinct fibers. Write $A\vee B=\{a\vee b:a\in A,b\in B\}$ and analogously for meet. Extend four nonnegative weights additively to subsets. If
$$\alpha(A)\beta(B)\le\gamma(A\vee B)\delta(A\wedge B)$$
whenever **both image sets are singletons**, then it holds for all pairs of subsets.

PROVED. For strictly positive weights $\lambda_1,\lambda_2$ it suffices, with $\alpha=\gamma=\lambda_1$, $\beta=\delta=\lambda_2$, to check that $\lambda_1/\lambda_2$ increases along covers and that for each interval $[u,v]$ whose interior is the disjoint union of two nonempty lattices with no cross-comparisons,
$$\lambda_1(I_1)\lambda_2(I_2)\le\lambda_1(v)\lambda_2(u)$$
in **both** orders of its two parts. After normalization law one dominates law two on increasing functions. For a single positive weight the interval test is equivalent to the full subset inequality and implies positive association.

## Why it works

PROVED. For fixed input sets restrict the two output weights to the actual image sets before summing each weight over fibers of the last doubling. Constant-image tests downstairs lift to one or two possible values on each output. A single doubled output splits one input into two groups. With both doubled, maxima and minima of the copy indices give the two-element chain test. Induct. For the shorter interval test, close complementary sets under lattice operations. Lemma 5.3 supplies intermediate intervals $C,D$ in the nontrivial split. The smaller inequalities read $\lambda_1(A)\lambda_2(D)\le\lambda_1(C)\lambda_2(u)$ and $\lambda_1(C)\lambda_2(B)\le\lambda_1(v)\lambda_2(D)$. Multiply and cancel. For association take upper sets, whose set of joins equals their intersection, then expand increasing functions in upper level sets.

## Limits

CHECKED. On a two-element chain the two crossed products $x,y$ are each at most $b=\gamma(1)\delta(0)$, and $xy\le b\gamma(0)\delta(1)$ by the diagonal tests. Expand $(b-x)(b-y)\ge0$ to obtain the required sum bound, handling $b=0$ directly. The uniform pentagon passes every pointwise weight test but upper sets of sizes three and two intersect in one of five points, giving negative covariance.

CHECKED. Theorem D on p. 3 prints an unindexed weight in its second hypothesis. Use the mixed condition of Lemma 5.6. In its induction on pp. 19–20 handle endpoint singletons first, even in a two-branch interval. They need the cover ratios and need not lie in the interior. Shift increasing tests by a constant to be nonnegative before using Corollary 4.4. I did not independently verify every lattice-structure lemma.

## Tried on

- **Yang–Mills (2026-12-26)** — ARGUED, untested for a positive coarse ensemble ordered by connectivity. First check congruence-uniformity and the entire branch sums on the smallest nondistributive interval. Signed recoupling coefficients or a failed pentagon test defeat this use. Association alone gives no magnitude for the trace correction.
