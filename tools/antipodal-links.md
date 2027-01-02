---
name: Flag links from three-coordinate tests and antipodes
does: Check nonpositive curvature of a cubical completion without listing high-dimensional cubes.
use_when: A sign system is closed under reversal and membership is determined by small coordinate restrictions.
kind: local-to-global
field: Cubical geometry
status: proved
checked: Codex checked the three-coordinate case split and a four-coordinate obstruction by hand.
source: https://arxiv.org/pdf/2612.36548v1 §3.2 pp. 5–6, Lemma 3.6 and Proposition 3.7
found: 2026-12-28
---

## Statement

PROVED. Let \(E\) be finite and \(\varnothing\ne T\subset\{\pm1\}^E\). Suppose \(T=-T\) and any word whose restriction to each set of at most three coordinates occurs in a word of \(T\) belongs to \(T\). Include precisely the faces of the Boolean cube all of whose vertices lie in \(T\). Every vertex link is flag, hence each component is nonpositively curved with the unit Euclidean cube metric.

## Why it works

CHECKED at \(v\) let directions \(I\) form a clique in its link. Flips of at most two members lie in \(T\). For an arbitrary flip set \(J\subset I\), test any three or fewer coordinates. At most two flipped coordinates are witnessed by the corresponding small flip at \(v\). If three are flipped, the restriction is witnessed by \(-v\). This fills the full cube. CITED Gromov's link condition.

## Limits

Four-coordinate testing does not suffice. CHECKED take all four-bit words except \(1110\) and \(0001\) in binary notation. The set is antipodal and trivially determined by four-coordinate tests. At \(0000\) directions one through three give a clique with no filled simplex. For discrete homotopy use [the median cover argument](median-lift.md) separately.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no use seen. A centre projection can discard the continuous dynamics even if the discrete link test passes.
