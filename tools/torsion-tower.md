---
name: Cyclic lifts and perfect subgroups as a dimension obstruction
does: Rules out a two-dimensional realization by testing torsion against finitely generated perfect subgroups.
use_when: A group has torsion and the proposed two-complex must have zero second homology and torsion-free first homology.
kind: counterexample
field: Algebraic topology and group theory
status: proved
checked: Reader checked the general finite-source termination argument and the retraction induction. The group decomposition uses Bass–Serre theory. No upstream Lean replay.
source: Howie’s theorem and termination https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000194-wall-d2-counterexample/tex/tower.tex#L3-L49 | Line of amalgams and successive retractions https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000194-wall-d2-counterexample/tex/group.tex#L31-L79 | Geometric obstruction https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000194-wall-d2-counterexample/tex/theorems.tex#L3-L15
found: 2026-12-22
---

## Statement

CITED and PROVED · Howie’s criterion in the note says that if \(Y\) is a connected two-dimensional CW complex with \(H_2(Y;\mathbb Z)=0\) and \(H_1(Y;\mathbb Z)\) torsion-free, every involution in \(\pi_1Y\) belongs to a finitely generated perfect subgroup. Perfect means equal to its commutator subgroup.

CHECKED · The same proof puts the image of **any** map from a finite connected complex with finite first homology into such a subgroup. In particular it works for elements of any finite order \(k\), by mapping the presentation complex of \(\langle x\mid x^k\rangle\).

PROVED · To exclude these subgroups, it suffices that the group map onto \(\mathbb Z\) with kernel a line of amalgams of solvable vertex groups, each admitting a retraction onto its left edge group trivial on its right edge group. All edges embed. In this case an involution alone precludes such a \(Y\).

## Why it works

CHECKED · Use simplicial models and fix one triangulation of the source after approximation. The homology hypothesis is equivalent to injectivity of the top boundary modulo every prime by universal coefficients and freeness of integral \(H_2\). This passes to subcomplexes. For an infinite cyclic cover of a finite target, a full column minor survives over \(\mathbb F_p[t,t^{-1}]\) since it survives at \(t=1\). Hence the hypothesis passes there too.

Replace the target by the finite image. While its \(H_1\) is infinite it surjects onto \(\mathbb Z\), and the map lifts since the source has finite \(H_1\). Take the image again. Each lift strictly increases the number of image vertices. Otherwise the surjective projection between images would be an isomorphism and give a section of a connected nontrivial cover. The source bounds the vertex count. At termination the image has finite torsion-free \(H_1\), hence zero. Its fundamental group and that group’s image in \(\pi_1Y\) are finitely generated and perfect.

PROVED · For a segment \(V*_E J\) of the line, extend the next vertex’s retraction to \(J\to E\) by killing later vertices. Retract onto \(V\). The kernel acts on the Bass–Serre tree with trivial edge stabilizers, hence is a free product of a free group and subgroups of conjugates of \(J\) (CITED). Induct on segment length. Absence of nontrivial finitely generated perfect subgroups passes through extensions, subgroups, directed unions and free products. For the last, the map from a free product to the direct product has free kernel. This proves the exclusion first for the kernel of the map to \(\mathbb Z\), then for the whole group.

## Limits

CHECKED · Ordinary vanishing of \(H_2\) alone fails for the real projective plane. Its first homology has order two. A three-cell can also kill a two-cycle without making the two-boundary injective. A perfect subgroup too large to be finitely generated poses no contradiction.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, no use seen. Homological termination relies on a fixed finite source. It yields no uniform spectral rate.
- Wall’s dimension problem for restricted classes of groups (2026-12-22) · PROVED in the note for its example in the sense of an obstruction. ARGUED, the test cannot detect torsion-free examples via a torsion element. Pair it with [the relation-module construction](relation-module-cancellation.md) when torsion is present.
