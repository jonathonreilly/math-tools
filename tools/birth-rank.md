---
name: Equality rank for signed walk sums
does: Impose globally distinct fresh labels while preserving cancellation on untouched steps.
use_when: A single repeated label is too cheap to pay for taking absolute values along a long path.
kind: bound
field: Analytic number theory
status: proved
checked: CHECKED by Codex by expanding the permutation determinant and separating local Fourier phases. No check of the full analytic moment.
source: Transference, equality rank https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Weighted-Dilation-Graphs-Smooth-Shifted-Primes-and-Totient-Fibers-September-24-2026/build/sections/02-transference.tex#L1043-L1241 | Signed memory, global distinctness https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Poisson-Dirichlet-Law-for-Prime-Predecessors-September-24-2026/build/sections/04-memory.tex#L784-L967
found: 2026-12-26
---

## Statement

PROVED in two weighted path models. CHECKED finite formulation. Let a signed or complex finite path sum be a matrix product between two vectors, their norm product at most \(B\). Each of its \(n\) steps is a sum over local choices, each producing values at some subset of its own designated addresses. There are \(A\) possible addresses overall. Label values belong to a finite alphabet. Let \(H\ge0,\ 0\le\delta\le1\), with \(\delta^0=1\). Assume

* Each full step has operator norm at most \(q>0\). After any multiplier of modulus at most one on its local choices, its norm is at most \(M\ge q\).
* For any disjoint blocks of at least two addresses each (including the empty collection), require all their addresses to occur, with equal values within each block. If \(r=\sum_C(|C|-1)\), the sum of absolute path weights with these constraints is at most \(H\delta^r\).

Then the sum \(S\) restricted to pairwise distinct **performed** labels satisfies
\[
 |S|\le\sum_{r=0}^{A} [z^r]\prod_{j=0}^{A-1}(1+jz)
 \min\{Bq^n(M/q)^{\min(n,2r)},\,H\delta^r\}.
\]
For the second hypothesis it suffices to have uniform absolute row budgets whose product, including boundaries, is \(H\), with each fresh draw conditionally costing at most \(\delta\) times its budget at any prescribed value. Keep the first value of each block in the conditioning even after its step disappears. A budget means a uniform upper bound before summing later choices.

## Why it works

Use the determinant of the equality matrix on performed labels. It is one for distinct values and zero for a repetition. Each nontrivial permutation cycle forces equality and costs its length minus one in rank. Adding an address as a fixed point or inserting it into an existing cycle gives the polynomial in the bound. Unperformed addresses must be fixed.

For a cycle of length \(h\), inject values into a cyclic group and average \(h-1\) independent characters of the differences from one pivot. For fixed characters this inserts only local multipliers, including the test that the address occurs. At most \(2r\) steps change. Alternatively bound absolutely, paying for just the \(r\) dependent draws. Take the smaller bound per rank. This explains why the two estimates need no joint conditional cancellation.

## Limits

The coefficient is at most \(\left(\binom{A}{2}\right)^r/r!\). At \(A=3\) the signed pattern is identity, three negative pairs, two positive triples. The latter two remove the spurious value \(-2\) on the triple diagonal. A stored label being replayed is no fresh draw. A maximum marginal atom alone gives no conditional bound. For useful savings the rank at which \(H\delta^r\) becomes cheap must precede the loss of too many signed steps.

## Tried on

- Yang–Mills (2026-12-26, ARGUED, open). In a signed expansion of winding clusters use addresses for first choices of spatial supports, treating revisits as memory. First test whether the position of a new support conditional on attachment still has a vanishing largest atom. A bounded list of neighbours fails immediately. Even diffuse choices need a Wilson-specific signed contraction uniform in the mesh.
- Ordinary Chowla correlations (2026-12-26, ARGUED, untested). Try on long signed moments of multiplicative shifts with repeated prime labels. The centering estimate on unrestricted steps remains separate.
