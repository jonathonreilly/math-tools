---
name: Pruning a prefix tree for weighted branching
does: Extracts levelwise uniform conditional choices from arbitrary tuples with a total logarithmic gain.
use_when: Large support is known but individual conditional entropies vary sharply.
kind: construction
field: Additive combinatorics
status: proved
checked: CHECKED the cited profile count by a direct induction and the weight estimate by summation.
source: https://hexagonmath.org/2612.05754v1 §4, pruning lemma and partial coverage proof
found: 2026-12-22
---

## Statement

PROVED. Let $A$ be a finite nonempty set of $r$-tuples, $r\ge1$, and $K\ge1$ an integer. There is a nonempty subset $E\subset A$ with exactly $b_j$ next symbols at level $j$ after every surviving prefix of length $j-1$, satisfying
$$\sum_{j=1}^r\max(0,\log(b_j/K))\ge\tfrac12\log(|A|/(2K)^r).$$
Uniform choice of a leaf then has maximum conditional atom $1/b_j$ at level $j$.

## Why it works

CITED profile count, CHECKED directly. The number of realizable positive branching vectors is exactly $|A|$. For a suffix vector $v$ let $h(v)$ count children of the root admitting that suffix. Exactly $1,\ldots,h(v)$ are possible first coordinates of a profile with that suffix. Summing $h(v)$ counts profiles in child trees, giving the induction from the trivial depth-zero tree. For $w(b)=\max(0,\log(b/K))$, the sum of $e^{-2w(b)}$ over positive integers is at most $K+K^2\int_K^\infty t^{-2}dt=2K$. Some profile therefore has weight exponential at most $(2K)^r/|A|$. Equal subtree sizes imply the conditional claim.

## Limits

ARGUED. The conclusion controls the sum only. To pay a separate budget per coordinate the paper reselects a new family on deficient coordinates. Projecting one fixed family may destroy its size. No claim about the probability of the surviving leaves under an arbitrary nonuniform law.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, untested. In a truncated boundary representation tree ask how much normalized weight survives pruning. A single dominant path plus many tiny branches defeats inference from support size to trace weight.
- Divisor sums (2026-12-22). PROVED application in §§4 and 7 to prime coordinates and digits.
