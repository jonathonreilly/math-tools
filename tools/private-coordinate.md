---
name: A private coordinate forcing a small cocircuit or a frame minor
does: Insert non-frame obstructions while excluding a uniform minor by controlling what remains after contracting one member of each gadget.
use_when: Differences within each exceptional group of columns have support at most two and one coordinate occurs only in that group.
kind: counterexample
field: Matroid theory
status: proved
checked: CHECKED (Codex) by direct quotient maps, counting supports for the excluded uniform minor and checking the four-versus-three argument.
source: https://github.com/Alphoenixx/preprints/blob/cd08b3e1592051bd19cf9b5c48a28e4982e893f7/preprints/Counterexamples-to-Structure-Conjectures-for-Matroids-Excluding-a-Uniform-Minor-December-26-2026/paper.pdf pp. 5, 7–10, 12–13, Lemmas 4.1, 6.2 and Prop. 7.3
found: 2026-12-28
---

## Statement

PROVED in the four-column case. CHECKED general form. Start with columns supported on at most two original coordinates over a field. Add disjoint families $F_i=\{z_i+y_{ij}\}_j$ of size at most $b$, using a different new basis vector $z_i$ for each family and original-coordinate vectors $y_{ij}$ such that every within-family difference has support at most two. Every nonempty minor is a frame matroid or has a cocircuit of size at most $b$. Here frame means a restriction of a matroid with a basis spanning each element by at most two basis elements.

## Why it works

CHECKED. Write a minor as $(R/C)|W$. If a surviving family avoids $C$, removing its survivors leaves a nonspanning set by the private coordinate. Its complement contains a cocircuit. Otherwise contract one $z_i+y_{ij}$ from each touched family first by mapping $z_i\mapsto-y_{ij}$. The kernel is exactly their span. Delete unused families. All remaining columns have at most two entries, so adjoining the coordinate basis frames them. CITED frame matroids are minor-closed.

PROVED example. Take $b=4$ and $F=\{z,z+a+b',z+a+c,z+b'+c\}$ on three original basis vectors $a,b',c$ in characteristic other than two. Include the three basis points and both sums and differences for each pair. Each four-point line forces a two-coordinate support in any frame. Indeed if every cocircuit on a restriction $X$ has size at least $g$, each used basis coordinate must occur at least $g$ times since removing all its users loses rank. Thus $g|S(X)|\le2|X|$. The three line supports are the three pairs on three coordinates. Each exceptional point uses at most one of these coordinates, yet any two exceptional points span a noncorner line point requiring a full pair. Four distinct choices from three are impossible. Also $U_{3,7}$ fails the support test ($15>14$) and has cocircuits of size five. Hence it is excluded, and dualizing excludes $U_{4,7}$.

## Limits

ARGUED. A shared new coordinate spoils the cocircuit step. High vertical connectivity is extra work. The source replaces terminal lines by long gain paths and cycles in a highly connected high-girth graph, so a small edge set is a forest with at most one terminal per component and can be peeled at nonterminal leaves. I did not rebuild the cited graph existence results.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no analogous private linear coordinate after gauge integration.
- Uniform-minor structure conjectures (2026-12-28) — PROVED use with repeated minors in §8. To change the excluded minor, first test its frame status and minimum cocircuit size.
