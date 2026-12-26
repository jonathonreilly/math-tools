---
name: Propagating missing subset sums by complementation
does: Turn one verified hole into infinitely many by reflecting it inside consecutive finite prefixes.
use_when: The prefix total approaches twice the next minimum and a small correction controls which reflected sums remain inaccessible.
kind: counterexample
field: Additive number theory
status: proved
checked: Independent kernel proof of all initial sums through 2087, hand induction for both continuations (Codex)
source: https://hexagonmath.org/2612.08065v2 §2, Proposition 2 and Theorem 3, pp. 3–4
found: 2026-12-26
---

## Statement

PROVED. For $h(a,j)=(5^a+5^j)/2$ take $D$ consisting of all $0\le j\le\min(3,a)$, $a\ge0$ integral. Use each term at most once. Infinitely many positive integers are absent from the finite subset sums of $D$. Adding the single term $625=h(4,4)$ restores every sum possible with the full alphabet $0\le j\le a$.

CHECKED general mechanism. For successive finite disjoint rows of positive integers let $T_s$ be the prefix total before row $s$ and $u_s$ the minimum among all rows from $s$ onward. If $0<n_s<u_s$ is a hole, then $n_{s+1}=T_{s+1}-n_s$ is also a hole whenever $0<n_{s+1}<u_{s+1}$. An invariant interval for these reflections with lower endpoint tending to infinity suffices.

## Why it works

CHECKED. A representation of the new number uses only the enlarged prefix. Its unused positions would sum to the old hole. Here $u_s=(5^s+1)/2$, $T_s=(5^s-1)/2+78(s-3)$ for $s\ge4$, by summing one row at a time. Start with $n_4=255$. If $78(s-2)\le n_s<u_s$ then
\[
 2\cdot5^s+78(s-2)\le n_{s+1}\le u_{s+1}-1 .
\]
This proves the invariant and unboundedness.

CHECKED in the Lean kernel. For the full rows zero through four, position $n$ in a bit mask records attainability. Appending weight $w$ takes the union of the mask and its left shift by $w$. [Holes.lean](../work/2026-12-26/b12/Holes.lean) proves the interpretation by induction, then checks coverage and disjointness against the fourteen exceptions below 2088 using kernel reduction. In particular 255 is absent even with all of row four, and $[256,2087]$ is covered. See the kernel log.

After adjoining 625 those five rows are complete. The covered interval has length $1832\ge u_5$. At a later row $a$, add $u_a$ first. A consecutive interval of length at least $u_a$ doubles its guaranteed length to at least $2u_a$, enough for each remaining term of that row. All four additions give length at least $5u_a\ge u_{a+1}$. Later rows cannot change the exceptions below 256.

## Limits

The reflected target must stay strictly below the new minimum. A later row with small outliers breaks this. The infinite induction is a hand proof. The finite verification uses an implementation independent of the paper's set enumeration.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use seen. A positive additive support, unused-position complement and a lower threshold excluding every later term would be needed. Even a single continuously weighted Wilson plaquette lacks this discrete exclusion.
