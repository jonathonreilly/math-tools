---
name: Continuation by signed energy doubling times
does: Exclude finite-time escape from a borderline stable-window estimate.
use_when: The absolute force bound loses a power of receiver energy.
kind: multiscale
field: Kinetic equations
status: claimed
checked: none
source: [T8:64–148](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/reasoning_traces/relativistic-vlasov-maxwell.pdf) and [Methods L404–408](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L404-L408)
found: 2026-12-19
---

## Statement

For a continuous positive energy suppose each first passage $P\to2P$, $P=2^kP_0\ge2$, of duration $I$ satisfies $P\le C(P\sqrt I+IP^2\log P/w)$ with $w\ge cP$ and fixed $C,c>0$. Escape takes infinite time.

## Why it works

One term must pay half, so $I\ge\min((2C)^{-2},c/(2C\log P))$. The dyadic sum diverges. The proposed force calculation keeps transport and acceleration together and counts angular exits.

## Limits

A signed estimate valid only before the first directional exit needs a bound for the remaining pieces. A larger logarithmic power may be summable.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. Count changes over stable periods on one mesh. A flat radiation profile evades any change-only test.
