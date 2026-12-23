---
name: Weighted simplex and exterior jet cost
does: Charge repeated low indices by the distinct Taylor orders needed for a nonzero minor.
use_when: A rectangular index box spends the same degree budget in several coordinates.
kind: counting
field: Diophantine approximation
status: claimed
checked: 2511 S6 checked the Laurent budget only
source: [T3:1203–1275](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/reasoning_traces/irrationality-exponent-of-pi.pdf) and [T3:1658–1733](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/reasoning_traces/irrationality-exponent-of-pi.pdf), [Methods L459–463](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L459-L463), [check C128–129](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63-check.md#L128-L129)
found: 2026-12-19
---

## Statement

Keep indices $e\ge0$ with $\sum e_i\log q_i\le H$ for $q_i>1$. In an exterior expansion with one vector per pair of index and nonnegative Taylor order, $r$ columns at the same index require total order at least $r(r-1)/2$ to survive. A replacement by itself plus higher filtration terms has determinant one on a complete finite filtered basis.

## Why it works

A repeated vector kills the wedge. Order the full jet basis before discarding terms outside the simplex.

## Limits

Incomplete jet families can lose rank. The trace's geometric rank condition and final irrationality exponent are separate claims.

## Tried on

- Yang–Mills mass gap (2026-12-19): Worked as a truncation warning. To compute coefficient $z^m$ against a remaining pole of order $h$, keep a child through $h+m$. No fixed cutoff yields a full germ.
