---
name: Finite-difference order from forbidden coloured complements
does: Turn a bounded negative mass in a lifted zero-sum problem into forced vanishing at one.
use_when: A partition generating function has finitely many restricted small multiplicities.
kind: counting
field: Additive combinatorics
status: proved
checked: Codex checked the complement reduction, the fixed points of the involution and the individual factors.
source: https://hexagonmath.org/2612.09429v1 §5 local polynomial and divisibility, lines 638–686
found: 2026-12-29
---

## Statement

**PROVED.** Let H be a finite abelian group of size h and d≥1. Take finite multisets T,U,V in \(\mathbb Z\oplus H\) of respectively zero, negative and positive first coordinates, U of total weight −d, and V supported on weights 1 through d with multiplicity \(m_{j,c}\le\lfloor d/j\rfloor\) for each colour c. Suppose their union has no nonempty zero-sum submultiset. Then
\[
 x^{\mathrm{wt}(V)}\prod_{(j,c):\,1\le j\le d,\ m_{j,c}<\lfloor d/j\rfloor}(1-x^j)
\]
is divisible by \((1-x)^{1+\lceil h(d-1)/2\rceil}\). Thus multiplying the sum over these triples by the unrestricted h-colour partition series gives at least this order of backward differencing.

## Why it works

**CHECKED.** Write \(-\sum U=(d,c_0)\). That part is forbidden. The remaining h(d−1) types pair by \((j,c)\leftrightarrow(d-j,c_0-c)\). In each two-cycle one part must be absent. A fixed point may occur at most once, below its cap of two. Each orbit therefore supplies a distinct factor. The cap has a counting meaning. A zero-weight subsequence cannot use more copies, so at saturation extra copies are free, while below saturation the geometric tail has to be cancelled.

## Limits

To apply this to a group with cyclic quotient of order q, first lift a zero-sum sequence to total weight q with d<q, using colours in the kernel. Any proper zero-sum subsequence has weight 0 or q, so it or its complement has zero weight and colour sum zero. I did not verify the exceptional-set estimate establishing such lifts. The polynomial alone does not impose the global colour sum.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · No direct use. The SU(2) representation product branches. It has no given integer lift with one bounded negative budget to which this involution applies.
