---
name: Forced common support after minimum-degree deletion
does: Turn a short list of possible degree profiles one column down into a forbidden all-ones submatrix.
use_when: Many columns must achieve a common minimum and the predecessor profiles have gaps.
kind: counting
field: Extremal combinatorics
status: proved
checked: CHECKED (Codex) by a parity argument that eliminates the source’s final profile enumeration. The input profile search remains external. Lean verified the binary parity implication.
source: https://github.com/stjordanis/miplib2017-and-combinatorics-certified-papers/blob/455b57be30d733e8ee03d60bc3dc00bd4be6e583/combinatorics_and_graph_theory/24641604_zarankiewicz_z13_19_z14_19_bounds/files/zk33_v3.pdf p. 6, Lemma 5 and https://github.com/stjordanis/miplib2017-and-combinatorics-certified-papers/blob/455b57be30d733e8ee03d60bc3dc00bd4be6e583/combinatorics_and_graph_theory/25012034_zarankiewicz_z15_20_bound/files/zk33_v4_1.pdf p. 10, Lemma 11
found: 2026-12-28
---

## Statement

PROVED for $s=t=3$. CHECKED generalization. In binary $M\times N$ matrices avoiding an all-one $s\times t$ rectangle, write $U$ for valid upper bounds on total ones at the indicated dimensions. At target $E$ suppose $1\le d=E-U(M,N-1)\le M$ and $N-(E-Nd)\ge t$. Let $\mathcal F$ contain every decreasing row profile possible at size $M\times(N-1)$ and weight $E-d$. For each possible row vector $Q\in\{0,\ldots,N\}^M$ of sum $E$ with $Q_i\ge E-U(M-1,N)$, form
$$\mathcal S_Q=\{S\subseteq[M]:|S|=d,\ \operatorname{sort}_{\downarrow}(Q-\mathbf1_S)\in\mathcal F\}.$$
If for each $Q$ this family is empty or its common intersection has size at least $s$, the target is impossible.

## Why it works

CHECKED. Every column weighs at least $d$. The excess can lift at most $E-Nd$ columns above that floor. Delete any minimum column. Its support belongs to the displayed family, hence $t$ such columns force the rectangle.

CHECKED shortcut. If every allowed predecessor degree is even, a deleted column must be exactly the odd rows of $Q$. In the source example $M=18,N=16,E=140$, input bounds $132,133$ and sole allowed predecessor multiset twelve eights and six sixes give $d=8$ and at least four minimum columns. All four would be identical, already impossible. No need to list the 123 candidate vectors.

## Limits

CITED inputs only. The earlier profile refutations depend on a checker with a documented gap (§2.1 in both versions). I checked the implication independently of those computations. An incomplete predecessor list would be unsafe. If the common intersection is small, testing $t$ supports with repetition can still work.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no global minimum-degree deletion profile for Wilson configurations.
- Zarankiewicz problem (2026-12-28) — CHECKED the parity shortcut also works for a fixed residue class modulo any integer greater than one, since the deleted bit is binary.
