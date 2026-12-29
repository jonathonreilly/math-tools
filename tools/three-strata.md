---
name: Compact nullity from a three-rank cochain test
does: Reduce null-homotopy of maps from compact spaces to integer solvability on finite incidence tables.
use_when: An open cover has three nested ranks and a contraction of its graph may fail on triples.
kind: local-to-global
field: Algebraic topology and Artin groups
status: proved
checked: CHECKED by Codex against the full cover definition, with an integral matrix criterion and a failure example. Topological extension was not replayed.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/artin-groups-k-pi-1.html §5, AU 1.23 and background AU 1.22
found: 2026-12-28
---

## Statement

**PROVED** AU 1.23. Call a space compactly null if nonempty and every continuous map to it from a compact Hausdorff space is homotopic there to a constant. Let \(X\) be simply connected with open compactly null sets \(U_x,V_y,W_c\) covering it, in ranks 0, 1, 2. Use the following [full cover hypotheses](https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/artin-groups-k-pi-1-background.html#B3cd852c9).

- Distinct sets of the same rank (distinct indices) meet only in the union of lower ranks.
- Supply incidence relations \(r_{01},r_{02},r_{12}\). Each incidence implies inclusion of the lower set in the higher. A meeting of ranks 0 and 1 or 0 and 2 requires incidence. A meeting of ranks 1 and 2 **outside** the rank-0 union also requires incidence.

For every finite choice of distinct indices at each rank and every abelian group \(A\), require that any table \(k(x,y,c)\) on chains \(r_{01}(x,y),r_{12}(y,c)\) split as
\[
k(x,y,c)=a(x,y)+b(y,c)-d(x,c).
\]
Then \(X\) is compactly null.

## Why it works

**PROVED** outline. Pull back to the compact source, select finitely many sets and use subordinate weights with at most one active index per rank. Simple connectivity contracts the incidence graph. Extensions over the third rank can disagree by loop-space classes. Modifying the edge homotopies changes the obstruction by exactly the displayed coboundary.

**CHECKED**. Put a row \((+1,+1,-1)\) in the three pair columns of each chain of a finite table, zeros elsewhere. It suffices to solve over \(\mathbb Z\) for the unit column vectors. The resulting integer right inverse works on every abelian group, and necessity follows by taking \(A=\mathbb Z\). A fast sufficient test peels a row with a private column repeatedly, then solves in reverse order using that column.

## Limits

A full \(2\times2\times2\) box fails. Its alternating sum annihilates all pair functions but gives 1 on a corner delta. Rational full rank alone can miss torsion. Each finite restriction must pass. The conclusion does not give a simultaneous contraction of a noncompact \(X\).

## Tried on

- **ARGUED · Yang–Mills (2026-12-28).** For local gluing errors test an alternating third difference before assigning them to pair terms. Three binary boundary choices supporting a nonzero difference kill exact pair splitting. This is a diagnostic only, without an estimate on the remainder.
- **ARGUED · General Artin \(K(\pi,1)\) conjecture.** Seek three ranks after grouping parabolic pieces, then test the first finite incidence table for a left null vector. Higher-rank intersections may violate the cover assumptions. Open beyond the proved cases.
