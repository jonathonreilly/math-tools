---
name: Parallel multiplication by sums of units
does: Replace many polynomial multiplications by two terms using shared diagonal maps and bounded integer matrices.
use_when: The number of distinct expensive scalar multipliers matters more than the replicated dimension.
kind: algebraic
field: Period comparison
status: proved
checked: Codex checked signs, diagonal ratios and the size bound for fixed exponent dimension.
source: "[Simultaneous multiplication lemma](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/build/main.tex#L12516-L12578)"
found: 2026-12-26
---

## Statement

PROVED. Over a commutative ring let $\mu_1,\ldots,\mu_r$ be units, $P_l=\sum_i\varepsilon_{li}\mu_i$, $\varepsilon_{li}\in\{0,1,-1\}$. On $N=2^r$ coordinates there are common diagonal $D$, integer $L$ and integer $R_l$ of real operator norms at most $r$ for the integer factors, with
$$P_l I_N=R_lDLD^{-1}+DLD^{-1}R_l.$$
The diagonal entries are subset products. If $\mu_i$ are Laurent monomials in $h$ fixed units with each absolute exponent at most $B$, at most $(2rB+1)^h$ values occur in the two diagonals together.

## Why it works

CHECKED. Index coordinates by ordered subsets of $[r]$. Give subset $S$ weight $\prod_{i\in S}\mu_i$ in $D$. Let $L_i$ wedge generator $i$ on the left, $R_i'$ contract by its dual, $L=\sum L_i$ and $R_l=\sum\varepsilon_{li}R_i'$. The maps are signed partial permutations. Conjugation weights $L_i$ by $\mu_i$. Off-diagonal pairs cancel by the exterior sign rule and $R_i'L_i+L_iR_i'=I$ on the two complementary cases of membership.

## Limits

Exponential width. The integer norm estimate gives no bound for $D^{-1}$ near a singular parameter. The paper charges distinct powers by height before replication. I did not check all subquotient estimates.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, failed for general holonomies. The two orders of a subset product disagree already for two noncommuting SU(2) matrices. Restricting to the torus would discard precisely that information.
- Effective period relations (2026-12-26) · ARGUED. Useful when many defining equations use the same monomials and normalized cost ignores the common multiplicity.
