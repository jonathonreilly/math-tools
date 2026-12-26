---
name: Complementary digit projections in every coordinate order
does: Splits a subgroup and its character annihilator into fixed digit slots with complementary free coordinates in every order.
use_when: A boundary or cut changes the decoding order but the tensor labels must stay fixed.
kind: construction
field: Finite abelian groups and tensor geometry
status: proved
checked: CHECKED by Codex using the projection kernel and the fixed low digits of a cyclic coset.
source: https://hexagonmath.org/2612.08182v2, Section Finite overlap for subgroup tensors, subsection The same digit ports in every direction
found: 2026-12-26
---

## Statement

PROVED. Let \(C\le\prod_i A_i\) for finitely many finite abelian groups. Split the groups once into cyclic prime powers, discarding trivial factors. Use the usual dual cyclic coordinates for \(C^\perp\), the characters trivial on \(C\). At a factor \(i\) of order \(p^\alpha\) give \(C\) the ordinary base-\(p\) slots of the representative in \([0,p^\alpha)\), and give \(C^\perp\) the reverse significance in these same slots.

In any order of factors, for predecessor set \(S\), put \(p^k=|\pi_{S\cup\{i\}} C|/|\pi_S C|\), using coordinate projections. Mark the top \(k\) slots in the primal labeling of each factor. Projection of \(C\) to all marked slots is bijective onto their Cartesian product. Projection of \(C^\perp\) to the other slots is also bijective. The slot labeling works for every order simultaneously.

## Why it works

CHECKED. Above any feasible prefix the allowed values are a translate of a subgroup of size \(p^k\). It consists of multiples of \(p^{\alpha-k}\) before translation. The bottom digits are fixed and the top digits extend the prefix uniquely. For \(A_B=\prod_{i\in B}A_i\), characters in the kernel of \(\pi_B\) on the dual code are exactly the characters of \(A_{B^c}\) trivial on \(\pi_{B^c} C\). Counting gives
\[
 |\pi_B C^\perp|=|A_B|\,|\pi_{B^c}C|/|C|.
\]
Read the dual in reverse order, reversing ties too. The ratio at \(i\) is \(p^{\alpha-k}\). Its free high digits occupy precisely the unused slots after the fixed reversal.

## Limits

The set of marked slots changes with the order. The digit relabeling need not respect addition. Without cyclic splitting a fiber subgroup may have the right size and still lack a free high part in the chosen coordinates. CHECKED independently by enumerating all 54 subgroups of \(\mathbb Z/4\times\mathbb Z/4\times\mathbb Z/2\) and all six coordinate orders. Both projections were bijective in all 324 cases. This checks the complementary projections only. I did not verify the subsequent geometric boundary limit.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use seen. The character count requires abelian duality, already available in the gapless control. Noncommuting holonomy constraints lack this projection formula.
