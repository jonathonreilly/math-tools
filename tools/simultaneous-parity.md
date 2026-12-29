---
name: One exceptional degree in a simultaneous-step graph
does: Forces both a scalar right inverse and a nonzero right annihilator by prescribing intersections of outgoing label sets.
use_when: Product terms admit common right translations and only a single coefficient needs protection.
kind: counterexample
field: Group algebras
status: proved
checked: Codex · Checked the two products, the minimal protection requirement and the extra-letter counts.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Torsion-Free-Group-Algebra-That-Is-Not-Directly-Finite-October-4-2026/direct-finiteness.pdf §§2–3, parity criterion and balanced types. Zero product in https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Torsion-Free-Group-Algebra-with-Zero-Divisors-September-23-2026/paper.pdf §§2, 6
found: 2026-12-27
---

## Statement

PROVED · Take two finite loopless labeled graphs with distinct outgoing signed letters at every vertex, edge reversal using a fixed-point-free inverse alphabet. Use the full components $A,B$ of roots $r,t$. In a group where all closed walks have trivial label let $g_x,h_y$ be the labels of root paths. Let $S_x$ denote outgoing letters. If every $A,B$ intersection has odd size then $ac=0$ in $\mathbb F_2[G]$ for $a=\sum_Ag_x$, $c=\sum_B h_y^{-1}$. If also every $A,A$ intersection (diagonals included) is odd except $|S_r|$ even, then $ab=1$ for $b=\sum_Ag_x^{-1}$. Under both intersection hypotheses, if no other $B$ vertex reads identity then $c\ne0$ and $ba\ne1$.

## Why it works

CHECKED · Move both coordinates along the same letter $u$. The product $(gu)(hu)^{-1}$ is unchanged. Each component in the resulting multigraph has an even number of odd-degree vertices. The unique even-degree exception leaves exactly its identity contribution. Only $t$ needs protection to show $c\ne0$, since $ab=1$ already shows $a\ne0$.

PROVED · For a realizable type prescription take one class per line of the projective plane of order 128, with $m$ vertices per class in $A$ and $m-1$ in $B$, $m$ sufficiently large and $1\bmod4$. Use the line as ordinary letters. Add seven Fano points at $r$ and elsewhere one Fano line complement or nothing. Use each complement on $(129m-1)/4$ vertices of $A$ and $129(m-1)/4$ of $B$, distributed nearly equally among classes. Each extra occurs in four complements, matching the ordinary frequencies. Intersections of complements have size two or four. Only the full set against itself flips the odd ordinary parity. Pair extras with distinct ordinary letters and pair the remaining ordinary letters. Match inverse slots by bijections within each side.

## Limits

The prescription guarantees parity even after restricting to components, but does not by itself exclude loops, protect roots or give torsion-freeness. The papers select matchings by probabilistic exclusion and cone surgery. I did not produce a specific good matching. Integer signs cannot be discarded outside characteristic two.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, failed for positive real weights. Two identical contributions add. A center sign could cancel a twisted observable, which would still leave the untwisted partition function uncontrolled.
