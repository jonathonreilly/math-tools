---
name: Counting transversals of folded difference classes
does: Bound the number of dense bipartite graphs admitting any of three difference labelings at once.
use_when: A vertex certificate forces exactly one chosen pair in each of many disjoint classes.
kind: counting
field: Graph labeling
status: proved
checked: Folding, product bound and asymptotic exponent by Codex
source: https://github.com/alpargarib/solved-conjectures/blob/22c1368d2980cf5a499195d8b650d7630291e851/results/bipartite-labelings/PROOF.md Counting bound and connected example
found: 2026-12-26
---

## Statement

PROVED. Fix two labeled parts of total size $p$ with $M$ possible cross pairs and $1\le q\le M$. At most
$$(2q+1)^p 2^{M-q}$$
$q$-edge sets admit an injection of vertices into $\{0,\dots,2q\}$ whose absolute edge differences, folded by $d\mapsto\min(d,2q+1-d)$, give each of $1,\dots,q$ once. This includes graceful differences $1,\dots,q$ and odd-graceful differences $1,3,\dots,2q-1$ with the usual smaller label ranges.

## Why it works

CHECKED. Every complementary pair contains one odd member. For a fixed certificate let $r_i$ count possible pairs folding to $i$. Valid sets are transversals, so at most $\prod r_i$ work. Since $r\le2^{r-1}$ for integral $r\ge0$ by induction, the cost is one bit per class even for wildly uneven classes. Union over certificates. For connectivity pin the stars at two opposite vertices. On $49+49$ vertices this leaves $\binom{2304}{1152}$ choices at $q=1249$ against $2499^{98}2^{1152}$ certificates with choices.

## Limits

CHECKED. For the unlabeled proportion put $N=\lfloor p^2/4\rfloor$. Divide by at least $2^N/p!$. Above $q=N/4$ the exponential saving absorbs $p!$, label assignments and all part sizes. Below it the binomial entropy exponent is $H_2(1/4)<1$. This fails for trees because $q=O(p)$. CHECKED the finite comparison by [exact integer arithmetic](../work/2026-12-25/b20/finite-checks.py). The lower count is over $10^{12}$ times the upper bound. The reported Lean proof was not replayed.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. A sum over representation labels has neither exact transversality nor a bound of this size on the certificate cost.
- Graceful tree conjecture (2026-12-26) · ARGUED, failed as a counting attack by the sparse test above.
