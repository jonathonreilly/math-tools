---
name: Switching by filling a hidden row
does: Bounds long decision paths by encoding rows that stay ambiguous after random filling.
use_when: A test sees shuffled tables with one distinguished row and many interchangeable copies of each legal answer.
kind: logic
field: Proof complexity
status: proved
checked: Reader checked the conditional row law, the decoder when an earlier term intervenes and the path count. No replay of arithmetic consequences.
source: Local representation and missed index https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000173-frege-depth-hierarchy/tex/switching.tex#L1-L40 | One-index proof, steps 1–5 https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000173-frege-depth-hierarchy/tex/switching.tex#L41-L95
found: 2026-12-22
---

## Statement

PROVED · Use the independent-table stage of the note. Fix a 3-CNF on Boolean variables. Each table is for a variable or a clause of three literals. Independently shuffle a fixed multiset with one star and at least \(M\) copies of each legal letter. Letters are bits for a variable and nonzero bit triples for a clause. A star projects its columns to the variable or the three actual literals. All other rows project to constants.

Fix an ordered disjunction of conjunctions of at most \(k\ge1\) signed column readings each. At a partial assignment, select the first term satisfiable by an extension falsifying no fully assigned clause. Stop if there is none or the term is already satisfied. Otherwise ask its first unset variable in a fixed order. For integer \(h\ge1\), \(M\ge2^{14}k\), the probability of any path of \(h\) queries is at most \(2^{-h}\).

## Why it works

CHECKED · Fill each star independently with a uniform legal letter. Conditioned on the filled tables the surplus letter is known but its original star is uniform among more than \(M\) rows. The locations are independent. Choose a long path before filling. If its first \(h\) causing terms hit \(g\) starred tables then \(3g\ge h\). With probability at least \(7^{-g}\) each fill agrees at first use with a satisfying partial extension for that term. Complete unset literal positions by ones, which preserves legality.

Decode with some stars restored. The real next term remains compatible, so the first compatible term in the partially restored input is no later. Either advice identifies a new star by one of at most \(k\) positions in this term, or the term sees no new star and must be the real next term. In that case advice supplies the answer. Even a spurious earlier term reveals a star. Stop at \(g\) discoveries. The at most \(2^{g+h}k^g2^h\le(128k)^g\) advice strings each guess \(g\) locations with probability at most \(M^{-g}\). Sum \((896k/M)^g\le16^{-g}\) over \(g\ge\lceil h/3\rceil\).

## Limits

PROVED · For the original lift the independent law arises after deleting one matching per chain and conditioning on the other colors. If every query-causing term involves at most \(k-1\) indices, then among \(kh\) indices one is missed along an entire length-\(h\) prefix. Removing terms using it preserves the prefix. The union bound costs \(kh\). Without the conditional symmetry or fixed term order the decoding need not work.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, no use seen. A continuous holonomy with an action-dependent conditional density has no guaranteed supply of identical rows.
