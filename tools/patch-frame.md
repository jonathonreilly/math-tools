---
name: Average alignment of overlapping local frames
does: Compare two coordinate frames by averaging ordered paths instead of taking the worst holonomy.
use_when: A patch has a bound on its summed link error but individual connectors may be poor.
kind: comparison
field: Geometric analysis
status: proved
checked: none
source: [Physical shells](https://github.com/nazeeh111/yang-mills-existence-mass-gap/blob/2b6a78ae7c14ed9453af5314aa8ee58ddef250be/paper/physical-shells.tex#L595-L666) Frame comparison lemma lines 595–666 of manuscript, scan [2026-12-19 L467](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-19-astra63.md#L467)
found: 2026-12-19
---

## Statement

In a four-dimensional lattice patch of side $W$ with compact unitary matrix group, use normalized Frobenius chord to identity and let $T$ sum internal link chords. Average the chord of coordinate-ordered shortest transports over all endpoint pairs and axis orders. It is at most $CT/W^3$. If two frames each have $T\le C W\sum_p|1-U_p|$ on their patches and the intersection is rectangular with every side at least $W/2$, a constant left rotation aligns the two frames there with average chord at most $C'W^{-2}$ times the sum of the two plaquette errors.

## Why it works

Any fixed link occurs on at most $CW^5$ paths out of order $W^8$ endpoint pairs. Sum triangle inequalities, compare the two transports along identical paths and choose an anchor endpoint realizing at most the average discrepancy.

## Limits

Requires thick overlap, common endpoints and an actual bound on each frame. It is a mean comparison. The manuscript's rank-21 estimate uses further action, history and posterior assumptions.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. This step can align local measurements across scales. Fixed physical separation in the cited short-distance approximation gives no large-separation decay.
