---
name: Star couplings from two extension counts
does: Couple many almost uniform matches sharing a prescribed tuple while making one other label nearly iid across branches.
use_when: Sparse constraint tables are revealed before the test is chosen, so pointwise concentration for a predetermined test is insufficient.
kind: counting
field: Random presentations and probabilistic combinatorics
status: proved
checked: CHECKED by Codex by double counting the two marginal errors and bounding collisions.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-hyperbolic-group-with-no-geometric-CAT0-action-September-25-2026/paper.pdf — §4.2–3, star overlaps and normalization (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-hyperbolic-group-with-no-geometric-CAT0-action-September-25-2026/build/sections/04-sampling.tex#L139-L434)
found: 2026-12-26
---

## Statement

PROVED, abstracted at the counting step. Let $\Omega$ be a finite nonempty set of assignments to labelled fields in an alphabet of size $N$. Fix a common field set $U$, a leaf $e\notin U$ and $1\le t\le N$. A star is an ordered list of $t$ assignments agreeing on $U$ and using distinct values across branches at each field outside $U$. Take any nonempty family of $Z$ such stars with multiplicity. Write $A_{j,s}$ for counts with branch $j$ equal to $s$, and $B_b$ for counts with ordered leaf list $b$ of distinct letters. For positive nominal counts $a,b_0$ put
$$
 D_j=\sum_{s\in\Omega}|A_{j,s}-a|,\qquad E=\sum_b |B_b-b_0|.
$$
In a uniform star each branch has total variation distance at most $D_j/Z$ from uniform on $\Omega$. Its joint leaf list is at distance at most $E/Z+\binom t2/N$ from iid uniform letters.

## Why it works

CHECKED insert $a/Z$ before $1/|\Omega|$ in the marginal difference. The extra numerator $\big|Z-a\,|\Omega|\big|$ is at most $D_j$ by summation. The factor two cancels the half in total variation. Repeat for leaves, then condition iid sampling on distinctness. This needs average absolute errors, so conditional second moments and Markov suffice without simultaneous pointwise control.

For independent Bernoulli array entries with probabilities $N^{-c}$ and fixed pattern and $t$, form two copies of a counting problem. Given branch membership, discard already forced trials. Given the leaf list, pin its letters only. If each nonempty remaining overlap fixes $q$ free letters and saves total exponent $C$, its relative variance cost is $O_t(N^{C-q})$ for a fixed pattern, provided candidates have equal probabilities and field assignments are uniform without replacement. Check $q>C$ for every realizable overlap in both counts and the original match count. Count shared trials just once. Enlarging $U$ can improve the extension test but can worsen the pinned-leaf test.

## Limits

Marginal iid approximation for leaves does not assert independence from the common tuple. The number of overlap patterns can grow with $t$. The paper fixes $t$ before growing the alphabet. I did not verify every incidence budget or the global disk-diagram estimate.

## Tried on

- Yang–Mills (2026-12-26). ARGUED try coupling many fillings of a shared seam. A deterministic nonconstant binary label of that seam cannot be made iid across copies. Test a proposed leaf for this dependence before estimating counts. CHECKED in the [commutator model](shared-commutator-trace.md) a two-leaf character test already detects a common Haar input. No independent Bernoulli presentation of the Wilson weights is supplied.
