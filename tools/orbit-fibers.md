---
name: Propagating an orbit obstruction by first-entry insertion
does: Transfers unequal orbit sums at one size to larger permutations through a recurrence on pattern counts.
use_when: A digit rotation commutes with truncation and individual orbits are expensive to enumerate.
kind: counting
field: Dynamical algebraic combinatorics
status: proved
checked: CHECKED insertion and an independent signed-count derivation by hand, with scalar lemmas checked by Lean.
source: https://hexagonmath.org/2612.05759v2 §§2–3 and 8, suffix projection and length-four recurrence
found: 2026-12-22
---

## Statement

PROVED. In $S_n$ rotate every Lehmer digit $L_i=\#\{j>i:\sigma_j<\sigma_i\}$ simultaneously by one modulo $n-i$, with zero-based indices. Fix two orbits at level $m$. Write $\Delta_n(f)$ for the difference of sums over their full preimages under standardizing the last $m$ positions. If
$$\sum_{x=0}^n f_{n+1}(\operatorname{ins}(x,\tau))=a_n f_n(\tau)+g_n(\tau)$$
where insertion puts rank $x$ first and preserves the order of $\tau$, and $g_n$ has equal mean on every orbit, then $\Delta_{n+1}(f)=a_n\Delta_n(f)$. A nonzero difference precludes equal orbit means. For every classical pattern of length four, the two level-four orbits with codes $0000,0010$ give a nonzero difference at every $n\ge4$.

## Why it works

CHECKED. The suffix map drops leading digits and commutes with rotation. All orbits at a level have size $\mathrm{lcm}(1,\ldots,n)$, and the two preimages are equal-sized unions of orbits. Sum the insertion identity and subtract. For a classical pattern $\pi$ of length $k$ the left side is
$$(n+2)[\pi]+[\mathrm{del}\,\pi]+\sum_{j=1}^{k-1}[\mathrm{move}_j\pi],$$
where brackets count occurrences, deletion removes the first entry and standardizes, and movement puts it in position $j$ without reordering the rest. The $n+1$ copies avoiding the inserted position are automatic. For each matching suffix of length $k-1$ there is a gap of admissible ranks of size one plus the number of old values in that gap. Their positions give the $k$ possible moves including the identity. This also gives a vector recurrence when the remainder is not invariant.

PROVED in §8. Normalize the length-four difference by $1440/n!$. The resulting quadratic is $4$ modulo $8$. [An independent signed count](../work/2026-12-22/b05/suffix-proof.md) derives this without the table of 24 polynomials and gives an extension to longer patterns.

## Limits

ARGUED. A vanishing preimage difference does not imply equal orbit means. These are full preimages, not one chosen lift. The paper's Lean project was not replayed. The local Lean file verifies the scalar polynomial and parity arguments only.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. No direct application. Exact decimation would have to preserve both the fine-fiber weights and the recurrence. Projection of observables alone does neither.
- Higher-length Lehmer rotation problem (2026-12-22). CHECKED by hand. For any fixed classical pattern of length at least four, at most two ambient lengths can escape this particular witness. At lengths divisible by four this witness works for all sizes. At any actual root other witnesses are needed.
