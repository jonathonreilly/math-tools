---
name: Equivariant labels meeting every compact graph test
does: Constructs a graph hitting a continuum of compact sets while respecting prescribed partial symmetries.
use_when: A dense graph must remain connected under many prunings or transports.
kind: construction
field: Set-theoretic topology
status: proved
checked: Codex checked the orbit cardinality argument without regularity of the continuum and the path obstruction.
source: https://github.com/Javilop/erdos-910-connected-sets/blob/43faed611ee16120daa7143c48875ca665697571/paper.pdf pp. 4–8, condition (3), Lemmas 3 and 5
found: 2026-12-26
---

## Statement

**PROVED** (label step of Lemma 5, isolated). Let \(C\) be a perfect nonempty Polish space with countably many partial homeomorphisms between open subsets. A generator has a prescribed bijection of a nonempty separable metric label space \(Y\), with the inverse assigned to the reverse move. Assume an invariant meager subset already has compatible labels and includes every point fixed by any nonempty reduced word wherever defined. There is an extension \(f:C\to Y\) respecting the moves whose graph hits every compact \(K\subset C\times Y\) with first projection of nonempty interior. One can avoid the exceptional set at every hit.

## Why it works

**CHECKED** Each nonempty open set contains continuum many points outside the meager set by the perfect set construction. Orbits are countable. There are at most continuum many compact tests by second countability. Well order these by an initial ordinal and choose a fresh orbit meeting the interior of each projection, prescribing a label from the fiber there. Fewer than continuum many orbits have been used at each stage, even for singular continuum. Distinct reduced transports to the same target would give a reduced loop. Extend on remaining orbits freely.

**PROVED** The paper arranges this situation by splitting rational gap positions, moving the last step of each forbidden reduced path off a nowhere dense set and freezing a fine rational mesh. To see why hitting matters, suppose disjoint open sets cover the graph above a nonempty clopen patch of a compact Cantor level and contain opposite constant heights throughout that patch. If the heights are joined by a path in \(Y\), the part of the product with that compact path outside both opens has full projection by connectedness, contradicting the test. For paths crossing finitely many excluded markers the paper first shrinks using dense terminals, then applies Baire to countably many compact path pieces.

## Limits

Compatibility on exceptional orbits must be arranged first. The construction need not be measurable. I did not check every motion estimate for the global tree homeomorphism or the dimension argument.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no use. Orbitwise choice supplies neither a measurable field law nor a quantitative bound.
