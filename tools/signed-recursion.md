---
name: Random monomials for a signed polynomial recursion
does: Sample a bounded unbiased estimate of a fixed-point coordinate with an exponential tail on total recursive work.
use_when: A local change of variables turns implicit weights into expectations of small signed polynomials.
kind: construction
field: Probability and combinatorics
status: proved
checked: Codex rederived the coefficient criterion, uniqueness and truncated-tree moment estimate. No implementation was run.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000098-sum-of-permutations-indifferentiable/sum-of-permutations-indifferentiable.pdf §9.2, Procedure 9.2 and Lemma 9.3, pp. 15–16
found: 2026-12-22
---

## Statement

**PROVED** (§9.2, stated using the bounds that its two polynomial families satisfy). On a finite index set let $F_i(s)$ be the expectation of a randomly drawn real polynomial in the coordinates of $s$. Write its terms as $c_\alpha\prod_{j\in\alpha}s_j$, with $\alpha$ a list allowing repetitions. Suppose almost surely
$$
 \sum_\alpha |c_\alpha|\le1,\qquad
 \sum_\alpha |c_\alpha|(2^{|\alpha|}-1)\le2/3.
$$
Then $F$ has a unique fixed point in the unit cube $[-1,1]^I$. To estimate its $i$-th coordinate draw the polynomial for $i$, choose a term with probability $|c_\alpha|$ and return its sign times the product of independent recursive estimates for its factors. Return zero with leftover probability. An empty product is one. The output lies in $\{-1,0,1\}$, has the desired mean, and its total call count $K$, root included, satisfies $\mathbb E 2^{K/4}\le2$.

## Why it works

**CHECKED**. The random child count $J$ obeys $\mathbb E J\le\mathbb E(2^J-1)\le2/3$. Telescoping products inside the cube gives that same upper bound on the sup-norm Lipschitz constant. The coefficient sum makes the cube invariant. For work truncated at depth $k$, induct on $k$. If all child exponential moments are at most two then the root costs at most $2^{1/4}\mathbb E2^J\le2^{1/4}(5/3)<2$, since $2\cdot5^4<6^4$. Monotone convergence gives termination and the work bound. Independence gives the fixed-point equation for the mean. In the paper the important preparation is to center vertex and color weights about one and scale them separately before expanding the two coupled recursions.

## Limits

Reusing a sample for a repeated coordinate estimates a moment instead of a power of its mean. A small signed derivative does not imply either absolute-coefficient inequality. Bounded variance per draw can still give poor relative precision for a very small mean. The result controls calls rather than the cost of drawing each polynomial.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED**, untested for corrections to a finite system of normalized block weights. Expand after removing a common extensive factor, then check the two absolute coefficient sums on one cycle of dependencies. If either grows under refinement, or normalizing loses the partition ratio, stop. Monte Carlo would not certify the requested inequality.
