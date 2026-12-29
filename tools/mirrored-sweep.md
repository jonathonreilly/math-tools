---
name: Extracting and reflecting a sweep in pair sorting
does: Lift an optimal reversal on m bins to 2m−1 bins without increasing its excess over the inversion bound.
use_when: The final permutation preserves a move graph and a tracked extreme item crosses its cuts in order.
kind: construction
field: Combinatorial optimization
status: proved
checked: Codex checked the greedy order, conjugation, slot formulas and cost by hand.
source: https://hexagonmath.org/2612.07537v1 Lemmas 2.1 and 3.1, Theorem 4.1, pp. 2–4
found: 2026-12-27
---

## Statement

**PROVED** Bin i starts with two copies of i, and a move swaps one card in each of two adjacent bins. Internal order is free. For minimum reversal cost a(m), m≥2, put B(m)=ceil(m(2m−1)/3). Then a(m)≥B(m) and a(2m−1)≤a(m)+(2m−1)(m−1), hence a(2m−1)−B(2m−1)≤a(m)−B(m).

## Why it works

**CHECKED** Relabel by destination. For each threshold, greedy exchange of inverted extremes at boundary i sets the count above threshold in the first i bins to max(F_{i−1},F_{i+1}−2,F_i−1). This monotone map beats every choice simultaneously. Rank identical pairs distinctly starting in descending order. A swap and two free internal sorts remove at most three inversions, giving B. Track a maximum card preferentially. Commuting disjoint moves sorts the word into early moves A to its right, its sweep C, then left moves B′. The final mirror permutation D=B′CA gives D=(DAD⁻¹)B′C. Conjugation preserves adjacency. Use free slot order to perform the initial sweep with full blocks P_i:(a,b|c,d)↦(c,a|d,b), updating later addresses.

**PROVED** Let U be the smaller fixed slot word after this sweep. For n=2m−1 let T concatenate forward runs of P_i from boundary j through n−j for j=1,…,m−1. Perform T, U on the first m bins, then T in reverse block order. **CHECKED** After T the pairs for j<m are (4(m−j),4(m−j)+2), then (2,2m−1), then (n−2r,n+2r) for 1≤r<m by shifting the first slots left each sweep. Swap slots everywhere and replace even ranks x by 2n+2−x and odd ranks by 2n−x. This involution inverts each block, exchanges start and goal and fixes the last m−1 pairs of this intermediate state. The transformed first pairs are (4j−2,4j) and (2m−1,4m−2). In their rank order the original first m pairs are exactly the smaller post-sweep state. Thus U bridges the two. T costs m(m−1), U costs a(m)−(m−1).

## Limits

**ARGUED** The lift gives an upper bound. Equality requires a good base. I did not execute the finite word checks or the bidirectional six-bin search.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no use identified. The Wilson transfer does not implement a prescribed terminal permutation of interchangeable slots.
