---
name: Forcing designated roles in an ordered matrix by a fixed prefix
does: Encode any number of local two-row and two-column tests inside one ordered induced pattern.
use_when: An unlabeled witness could mix different tests and the data rows have bounded trace complexity.
kind: rigidity
field: Ordered matrix removal
status: proved
checked: Codex checked both majority cases, uniqueness of signatures and the suffix count.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Polynomial-removal-fails-for-ordered-binary-matrices-September-25-2026/paper.pdf (§§2–3, anchor rigidity and body roles) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Polynomial-removal-fails-for-ordered-binary-matrices-September-25-2026/build/sections/03-pinning.tex#L20-L177
found: 2026-12-28
---

## Statement

PROVED for the tree construction. CHECKED sufficient hypotheses. Copies are on strictly increasing indices on both axes with all zeros and ones prescribed. Start with a \(64\times64\) matrix \(S\) having ones off the diagonal and zeros on it. Overwrite rows 33 through 64 in columns 60 through 64 with all five-bit words in lexicographic order. Use the pattern
\[
 H=\begin{pmatrix}S&e_1&e_2\\ e_1^\top&1&0\\ e_2^\top&1&1\end{pmatrix},
\]
where the \(e_j\) are unit coordinate vectors. Prepare an ordered binary host as follows.

1. On each axis place all anchor blocks first, one per test (called a mode). Each block has 64 consecutive nonempty groups. Fill pairs of blocks from one mode by blowing up \(S\) with these groups. Put zero between distinct modes.
2. For each mode designate two disjoint row sets and two disjoint column sets among the remaining positions. Against the opposite anchor block use the word \(e_j\) on role \(j\), zero on unassigned positions, constant throughout each opposite group. On each axis, apart from a possible single class of identical dummy positions, each remaining position belongs to at most four modes.
3. On the remaining rectangle no five columns realize all 32 possible words down the rows.

Every copy of \(S\) takes one representative per anchor group in a single mode. Consequently a copy of \(H\) is exactly a choice of such representatives followed by a copy of the displayed two-by-two corner on the designated roles of that mode, in increasing order.

## Why it works

CHECKED. All rows of \(S\) differ, as do all columns. The first 59 diagonal holes identify those rows and columns against the first 59 positions. The last five rows have different last words and the last five columns are different bit functions. Hence a group or dummy class is used at most once per axis. If both axes use at most 32 anchor positions the last 32 rows on the last five columns violate hypothesis 3.

If more than 32 selected rows are anchors, each column needs at least 31 ones against the first 32 rows. A variable column has at most four. Thus at least 63 columns are anchors, all of one mode since any two have a common one there. All selected anchor rows must be from this mode or have at most one one. Even a dummy column then has at most one one on the first 32 rows. With all columns anchors, the density forces all rows to be anchors too. Interchange the axes for the other majority. Order fixes the enumeration and the two unit vectors fix the roles.

## Limits

CHECKED shortcut for hypothesis 3 in the [tree example](shared-leaf.md). Partition variable columns into classes, each with an internal order. If each variable row uses suffixes of at most three classes and is zero elsewhere on variable columns, its trace on five columns is specified by the first selected one per active class. There are at most \(1+5+10+10=26\) traces. An identical dummy row class adds at most one. A dummy column constantly one on this rectangle precludes shattering directly. The prefix costs 64 groups **per mode** per axis. The rigidity theorem concerns the original host. It need not hold after edits.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no application seen. The construction requires exact signatures and forbidden patterns. A strictly positive fluctuating weight gives neither.
- Classifying polynomial removal for ordered patterns (2026-12-28) — ARGUED, open direction. Try replacing the corner by another fixed two-by-two rule. Check the trace count and the edit lower bound separately. Unplanned copies that realize all five-bit traces invalidate this proof.
