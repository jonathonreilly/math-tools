---
name: Odd-order penalty for cycle returns of stochastic tensors
does: Force triangle returns or a loss on four-cycles for three-way tensors with unit marginals.
use_when: Pair transition matrices come from a common tensor at each vertex and the alphabet size is odd.
kind: bound
field: Extremal hypergraph theory
status: proved
checked: CHECKED by Codex by reconstructing the residual assignment test and Hamming triangle inequality
source: https://hexagonmath.org/2612.09486v2 §7 p. 13, Lemma 5
found: 2026-12-29
---

## Statement

PROVED. At each vertex of \(K_4\) put a nonnegative tensor on the three incident symbols, each in \([r]\), with each one-coordinate marginal equal to the all-ones vector (total mass r). Around any simple cycle C, at each vertex sum out the unused symbol to form the doubly stochastic matrix from incoming to outgoing symbol. Let \(Z_C\) be the trace of the product in order. For odd r, counting unoriented cycles once,
\[
 \sum_{C_4}(r-Z_C)+3\sum_{C_3} Z_C\ge3.
\]

## Why it works

If any pair matrix scores strictly above \(r-1\) on a permutation, align that permutation with the diagonal. The matrix of tensor masses \((i,i,j)\) is substochastic of total mass above \(r-1\), so Hall forces a perfect matching. Subtract the largest supported multiple of that permutation tensor, renormalize and repeat until exhausted or residual. Multiaffinity reduces to these alternatives. A residual vertex costs at least one on each four-cycle by decomposing the complementary doubly stochastic product into permutations.

For permutation tensors relabel states so three edges at vertex one are identities. Write p,u,v for edges 23,24,34. A fixed point of p already pays by a triangle. Otherwise the total four-cycle cost is \(d(p^{-1},v)+d(p,u)+d(u,v)\ge d(p,p^{-1})\) in Hamming distance. An odd-order derangement needs a cycle of length at least three.

## Limits

Even r admits a fixed-point-free involution on all three remaining edges. The strict assignment threshold matters. Binary even-parity triples of weight 1/2 plus 222 of weight one have pair score two for r=3 but no supported permutation tensor. I did not audit the full palette stability argument.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED. No direct use seen. SU(2) integer-spin dimensions are odd, but amplitudes are not nonnegative stochastic tensors. Replacing them by moduli changes the contractions.
- Uniform Turán densities (2026-12-29) — PROVED in the source as a parity cost toward the star problem. A larger configuration must still provide compatible three-symbol marginals.
