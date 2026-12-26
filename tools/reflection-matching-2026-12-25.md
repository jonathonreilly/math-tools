---
name: Chronological matching of reflected walks
does: Turns admissible alternative cuts into a bounded-preimage map at every distance scale.
use_when: A reflection gives the right event but the inverse cut is ambiguous.
kind: counting
field: Planar probability
status: proved
checked: Codex read the collision exchange and checked the factors 2, 32 and 65².
source: https://hexagonmath.org/pdf/2612.07705v1#page=2, Theorem 1.2 and Lemmas 2.1, 3.1
found: 2026-12-25
---

## Statement

PROVED (Korsky). For the uniform law on $n$-step nearest-neighbour self-avoiding walks $\omega$ in $\mathbb Z^2$ starting at zero, $n\ge1$, let $D=|\omega_n|$, $R=\max_i|\omega_i|$ in Euclidean norm. Then $\Pr(R\ge16r)\le65^2\Pr(D\ge r)$ for $r>0$. More locally, fix ordered signed coordinate axes, ordinary or rotated by $45^\circ$. In any family of positive-width walks visiting the left, right, bottom sides of their bounding rectangles in that order at strictly increasing vertex times and reaching $x\ge x_0+b$, $b\ge0$, one can choose a tail reflection about $x=x_i$ between a left visit and a later bottom visit with $x_i\ge x_0+b$, preserving simplicity and giving multiplicity at most two.

## Why it works

PROVED. Within each vertical direction try admissible prefix maxima in order, reserving a later suffix maximum for each unmatched walk. A collision permits an exchange of the two cuts by commuting reflections. The second image is simple by a Jordan polygon argument and was unused when needed. Axis choices and traversal reversal cost 32. A preliminary reflection moves the remaining far walks into the class controlled by the first comparison.

## Limits

CHECKED. Simplicity of the alternate reflection uses planar separation and local vertical monotonicity. Weighted paths also need a weight-ratio bound. The estimate gives a constant times $\sqrt n$ for mean distance and leaves divergence of the normalized mean open.

## Tried on

- Yang–Mills (2026-12-25) — ARGUED, open for positive planar contours only. A branching sheet lacks the planar exchange proof. Check the first local self-intersection and signs before counting possible inverse cuts.
