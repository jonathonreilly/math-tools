---
name: Encoding a safety game by two rooted trees
does: Convert survival against all first moves into a colour-preserving isomorphism.
use_when: An existential reply must be selected while keeping its own continuation attached.
kind: logic
field: Descriptive set theory
status: proved
checked: Codex checked the reply extraction and the prefix bijection at finite depth.
source: https://hexagonmath.org/2612.09427v1 § Two rooted trees for one game, matching lemma, lines 1441–1567
found: 2026-12-29
---

## Statement

**PROVED.** In a perfect-information game with nonempty move set Cantor space, each round I chooses a then II chooses b. Loss for II is detected at a finite completed history, and II wins iff loss never occurs. For each history s one can construct two rooted trees \(A_s,B_s\) of finite addresses with countably many colours, potentially continuum branching, which are isomorphic preserving roots and colours iff II has a winning strategy from s.

## Why it works

**CHECKED.** On loss use distinct terminal colours. Otherwise use identical indexed lists of first moves, encoding each bit by a leaf coloured by position and bit. At a, give both sides an unindexed collection of Cantor-many copies of each \(V_b\). Give the left also Cantor-many copies of U. U has an indexed list over c with children \(A_{s(a,c)}\). In \(V_b\) change just the b child to \(B_{s(a,b)}\). Reserve distinct palettes for structural levels.

The image of the zero-address U copy determines b. Follow the matching at that index and repeat. Conversely for a winning reply b prefix 0 to addresses of its old V copies and 1 to addresses of U copies, mapping both onto the right b copies. Use identities except at the changed continuation, where the strategy recurses. Every finite address requires only finitely many calls.

## Limits

An arbitrary payoff not detected by finite loss is not covered. The Borel transfer and compact coding of these trees into face data were not checked in full.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · No use seen for the Wilson estimate. The construction encodes existence of a strategy, not a quantitative uniform margin.
