---
name: Closing midpoint moves around a Heisenberg hexagon
does: Six commutator relations give a logarithmic-size finite set with no extremal point.
use_when: A central direction in one nilpotent subgroup is an outer direction in a neighbouring one.
kind: construction
field: Orderable groups
status: proved
checked: CHECKED by Codex by expanding the midpoint identity and tracing the six box inclusions
source: https://doi.org/10.5281/zenodo.25656483 HigherRank.pdf Theorem 2 and Lemmas 3–4 pp. 1–3
found: 2026-12-26
---

## Statement

PROVED. In a group let s_i, i modulo six, have infinite order. Suppose adjacent elements commute and [s_{i−1},s_{i+1}]=s_i^{m_i} with [u,v]=uvu^{-1}v^{-1} and nonzero integers m_i. For M=max |m_i| there is a nonempty set of at most 920⌊log₂ M⌋+1610 points in which every x has both gx and g^{-1}x in the set for some g≠1. In particular the group is not diffuse.

Here are explicit instructions. Put t_i=s_i^4, k_i=2|m_i|. For k≥2 let D(k) include 0,±1,±2 and both signs of every term ≥3 in the sequence beginning at k and repeatedly taking the ceiling of half until reaching 2. For a row indexed i in the table let * mean D(k_i) and an integer j mean all integers between −j and j. Map the union of the resulting boxes into the group by multiplying t_j raised to coordinate v_j in order 2,0,1,3,5,4.

| i | v₀ | v₁ | v₂ | v₃ | v₄ | v₅ |
|---|---|---|---|---|---|---|
|0|*|0|2|0|2|0|
|2|0|1|*|0|2|1|
|4|0|2|0|1|*|1|
|3|0|2|0|*|0|2|
|5|0|2|1|0|1|*|
|1|1|*|1|0|2|0|

## Why it works

CHECKED. Every internal ladder value has symmetric neighbours by using 0 or 1 and the preceding larger value, reflecting for negative terms. The small values use ±1, or 0 and 2, or the first available 3 or 4. Any non-extreme ordinary coordinate also allows a linear midpoint. Left and right multiplication preserve z=xy^{-1}x.

At an end of the ladder the two outer generators and t_i can be brought together by adjacent commutations because v₃=0 for i=0,1,5 and v₀=0 otherwise. Call them u,v,w with w=t_i central in this triple and [u,v]=w^{2κ} for κ=±2m_i depending on order. For x=u^a v^b w^r, r=±k_i, choose signs e,f with κef=r. Taking y=u^{a+e}v^{b+f} gives xy^{-1}x=u^{a−e}v^{b−f} since the residual central exponent is 2r−2κef. Equality x=y would force u^e v^f central, contradicting the nontrivial commutator with u. In the table each row sends both neighbours into the next cyclic row by changing the centre to zero and its two adjacent coordinates by one. The six box sizes sum to at most 230 max|D(k_i)|. The ladder has ≤4⌊log₂ k_i⌋+3 values.

## Limits

Non-diffuseness alone does not imply failure of unique products. No injectivity of the box map is required. I did not replay the paper's formalization or the lattice examples.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No use seen. In SU(2) the centralizer of a noncentral element is abelian, contradicting this nontrivial neighbour commutator when the centre generator has infinite order.
- Diffuseness of linear groups, PROVED criterion. Test the six relations inside finite-index subgroups using common powers. Infinite order matters for avoiding collapsed neighbours.
