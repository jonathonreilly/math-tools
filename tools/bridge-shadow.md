---
name: Changing the disk trace in a bridge cancellation
does: Detect a cancelling pair missed by a fixed equatorial routing test.
use_when: A combinatorial reduction fixes one representative of a disk that can move geometrically.
kind: counterexample
field: Knot theory
status: proved
checked: Codex checked the blocker and shadow predicates in Lean 4.37.1 without axioms
source: https://hexagonmath.org/2612.08385v1 §§1–3 and §6, pp. 1–3, 6
found: 2026-12-26
---

## Statement

PROVED. In a radial bridge presentation use binding positions $0,\ldots,32$ cyclically with lower intervals $[0,4],[10,16],[19,30]$. Upper chords alternate pages at successive positions. The three traversal lists, with starting pages, are
\[
\begin{array}{c|l}
N&16,22,5,3,24,14,18,20,7,31,29,9,11,27,0\\
S&4,23,15,17,21,6,2,25,13,19\\
N&30,8,12,26,1,32,28,10.
\end{array}
\]
This presentation is terminal under Musick's cited grammar but admits a cancelling pair. In particular a shortening test requiring an empty binding arc between path positions of odd index difference at least three fails everywhere, even if it ignores terminals and all other positions of the tested path.

## Why it works

Keep the lower bridge $\beta=[19,30]$ and replace only its disk shadow by $\alpha$, from 19 to $7.5$ on S and from $7.5$ to 30 on N. CHECKED. The second path shares just 19 with this shadow and its same-page chords never interleave the shadow. The Lean file ChordCheck.lean tests these endpoint facts and both complementary arcs of every snip candidate against the other two paths' interiors.

PROVED. With lower radius one, upper radius two and separating sphere at $3/2$, glue the cone on $\beta$ to the cone on $\alpha$ along their two common radii up to one. Their union is a disk avoiding the other lower bridges. The radial strip for the second upper path meets it in just the shared endpoint. CITED cancellation criterion then reduces bridge count.

## Limits

The kernel check establishes the finite predicates only. I did not replay the authors' Lean project, the full grammar, or the Reidemeister sequence. One terminal run does not defeat every strategy.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. A different witness could matter in a variational proof, but no bridge-disk structure is present.
- Polynomial-time unknot recognition (2026-12-26) — ARGUED, use this as a regression case for any claim that a fixed choice of shadows suffices.
