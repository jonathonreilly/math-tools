---
name: Triangular control of logarithmic widths
does: Keep repeated restriction losses polynomial by forbidding feedback at the same level.
use_when: New charts have buffered boundaries and earlier constraints can remain as weights.
kind: multiscale
field: Additive combinatorics
status: claimed
checked: 2511 T7 checked the conditional error example
source: [T7:1201–1245](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/reasoning_traces/quasipolynomial-arithmetic-progressions.pdf) and [T7:1394–1439](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/reasoning_traces/quasipolynomial-arithmetic-progressions.pdf), [Methods L471–476](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L471-L476)
found: 2026-12-19
---

## Statement

For fixed depth $d$ and polynomially many rounds in $N$, set $Q_i=\log(2/w_i)$ with $0<w_i\le1$. Start polynomially bounded. If each increase is at most a fixed polynomial with nonnegative coefficients in $N$ and the old $Q_{i+1},\ldots,Q_d$, all $Q_i$ remain polynomially bounded.

## Why it works

Sum first at the top level. Descend one level at a time while leaving old chart weights in the conditional law.

## Limits

A payment proportional to $Q_i$ itself can double it each round. Growing depth may destroy the polynomial bound.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. A bad event coinciding with a chart of mass $w$ has conditional error one. Normalize on the old pinned law before pricing new shells.
