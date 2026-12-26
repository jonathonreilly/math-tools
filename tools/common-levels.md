---
name: One external choice and infinitely many recurring tests
does: Turn separate positive success probabilities into a fixed environment and a common subsequence realizing unboundedly many tests.
use_when: Each sample supplies countably many dependent outcomes and changing the external parameter between tests would spoil the conclusion.
kind: local-to-global
field: Probability and arithmetic geometry
status: proved
checked: CHECKED conditional compactness and recovery of genuine finite samples by hand. No audit of the arithmetic probabilities.
source: https://hexagonmath.org/2612.07056v2 §14.5, pp. 70–71, conditional selection at the end of the theorem of §14.1
found: 2026-12-26
---

## Statement

PROVED in the application, where the paper credits a prior selection lemma. CHECKED formulation. Fix a probability space of exterior parameters $x$ with separable $L^1$. For each integer $B$ draw an auxiliary sample conditionally on $x$ via a probability kernel. The sample yields measurable bits $b_{B,j}$, $j\ge1$, and a base event $E_B$. Assume $P(E_B)\to1$ and $\inf_j\liminf_{B\to\infty}P(b_{B,j}=1)\ge p>0$. Dependence within each row is unrestricted.

There are one fixed $x$, strictly increasing $B_l$, one actual auxiliary sample at each selected $B_l$ and an infinite set $J$ such that $E_{B_l}$ holds eventually and $b_{B_l,j}=1$ whenever $j\in J$ and $l\ge j$. Samples may change with $l$, never separately for two tests in the same row. One can impose countably many base tests if each fixed finite prefix passes with probability tending to one.

## Why it works

CHECKED. Zero every bit off $E_B$. For each finite binary word take its conditional prefix probability as a function of $x$. Extract one weak-star convergent subsequence in the unit ball of $L^\infty$ for all words by separability and diagonalization. Positivity, normalization and the two-child sums pass to the limits off one null set, giving a conditional law on infinite words. Each bit has averaged probability at least $p$, so every tail union does too and the probability of infinitely many successes is at least $p$.

A positive limiting prefix probability implies positive probabilities for infinitely many actual rows at that same $x$, almost surely. For each starting row test weak-star convergence against the indicator of the set where that prefix has probability zero from then on. Take the countable union of exceptions. Pick an exterior point and infinite-success word avoiding all zero-probability prefixes. Realize its first $l$ bits at an increasing row. The first one forces the base event thereafter. For countably many base tests grow the prefix sufficiently slowly by a diagonal choice.

## Limits

CHECKED. The lower bound must be common to all tests. If one random index $j$ with probabilities $2^{-j}$ is marked per row, every individual probability is positive but two marks can never coexist. An alternating parity pattern with a fair phase also shows that success at every index cannot be required. The distribution of $x$ must be shared across rows.

## Tried on

- Yang–Mills mass gap (2026-12-26) · ARGUED, open. On a fixed construction and refinement let $j$ enumerate increasing periods and $B$ index finer admissible meshes, with one common external choice of physical bound or auxiliary data. Mark a bit only for the actual coupled two-box estimate on a good mesh, with all base tests. Uniformly positive limiting success would give the required order of subsequences. Test whether success disappears for every fixed physical bound or whether each period needs a mutually incompatible coupling. This selects witnesses and supplies no pressure bound.
- Integral division points (2026-12-26) · PROVED application. Fix complex data once, realize the entire finite family of receiving comparisons on each successful replication level.
