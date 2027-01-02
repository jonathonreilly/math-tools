---
name: Residue compensation preserving mixed differences
does: Keep every switched product in one residue class without losing a signed rectangular sum.
use_when: The desired term uses one prime per group but congruence corrections can create unwanted terms.
kind: construction
field: Analytic number theory
status: proved
checked: Codex · checked cancellation, both marginal laws and the second moment extraction
source: https://hexagonmath.org/2612.09401v1 §7, a large mixed difference, and §8, common cofactor
found: 2026-12-29
---

## Statement

PROVED · For $r\ge1$ take $r$ disjoint finite prime groups coprime to a positive modulus $W$. Give each group two auxiliary lists, each containing one squarefree representative of every unit class mod $W$, with prime supports disjoint across lists and from original groups. A group can switch from empty to a chosen subset, then adjoin prime factors of one representative from each list. Let $A$ be a real array on the enlarged product of groups and $F$ the sum of entries on a selected rectangle, plus arbitrary terms each missing a group (independent of that group's switch).

One can choose the subsets and corrections so that every group's product is $1$ mod $W$ in both settings, and the absolute alternating difference of $F$ over the $2^r$ settings is at least $2^{-r}\|A_{\rm original}\|_2$.

## Why it works

CHECKED · First give each original prime an independent sign. The signed sum with product signs has second moment exactly the squared Euclidean norm because distinct tuples differ in a coordinate. Split a successful sum into sign rectangles and keep a large one. In each group and each setting with uncorrected product $b$, choose uniform unit $u$ and the two representatives for $u,b^{-1}u^{-1}$. Both marginals are uniform at either setting, so expected corrected membership differences are precisely the desired original indicators. Independence across groups factors the expectation of the mixed difference. Some deterministic choice attains its absolute lower bound.

## Limits

Terms using two primes of the same group need extra control. The paper arranges a support maximum on adjacent scales to exclude these and extra cofactor dependence. I did not verify the sieve supplying the lists or the determinant divisibility proof. One deterministic compensator could encode the switch.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) No direct use identified. A pair of center corrections might preserve individual laws but a loop meeting both sees their dependence.
- ARGUED · A possible tool for irrationality questions for sparse Lambert series when a common modulus must survive inclusion and exclusion. Untested.
