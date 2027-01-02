---
name: Optimized section contribution in orbifold BMY
does: Extract a positive term per disjoint exceptional section in a five-fibre pencil.
use_when: The ordinary canonical class inequality misses the cost of many base points.
kind: bound
field: Algebraic surfaces
status: proved
checked: Codex recomputed the section terms and rational minimizer.
source: https://hexagonmath.org/2612.09431v2 §6 inequality with sections, lines 478–523
found: 2026-12-29
---

## Statement

**PROVED.** Let a smooth rational complex projective surface X admit a non-isotrivial relatively minimal semistable fibration over the projective line with exactly five singular fibres and nonhyperelliptic general fibre of genus g≥9. Contract vertical (−2)-curves and write \(r_f=\sum_x1/m_x\) over the resulting fibre nodes with local equation \(xy=t^{m_x}\), including ordinary nodes with m=1. Suppose p pairwise disjoint sections of self-intersection −1 avoid the contracted curves. For rational \(1/5\le u\le3/5\),
\[
 3u^2r_f\ge K_X^2+(1+5u)(2g-2)+p(5u-1)^2/4 .
\]

## Why it works

**CITED.** Apply Langer's orbifold Bogomolov–Miyaoka–Yau inequality on the contraction with coefficient 1−u on the five fibres and β on the sections. The quotient chart of degree m gives node weight \(u^2/m\). **CHECKED.** Each section adds \(\beta(3-5u)\) to the orbifold Euler number, since before adding it the weighted section has Euler number \(2-5+5u\). It adds \(2\beta(4-5u)-\beta^2\) to the log canonical square by adjunction. The balance is \(\beta^2-(5u-1)\beta\), minimized at \((5u-1)/2\in[0,1]\). Without sections the Euler and square terms are \((3-5u)(2g-2)+u^2r_f\) and \(K_X^2+10(1-u)(2g-2)\).

## Limits

Intersections introduce cross terms. The paper checks log canonicity and effectivity before applying BMY. I did not rederive its surface classification or equality case.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · No use seen. The curvature inequality needs a log surface with a controlled boundary divisor.
