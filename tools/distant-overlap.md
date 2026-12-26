---
name: Budgeting exceptions by distant overlap
does: Separate heavy concentrations at total cost independent of the number of time windows.
use_when: Each test sees a weighted subset and distant tests have small intersections.
kind: concentration
field: Harmonic analysis
status: proved
checked: Multiplicity estimate including the zero-overlap case (Codex, by hand)
source: https://hexagonmath.org/2612.08286v1 §4.1 Lemma 4.1 pp. 16–17, application (7.3)
found: 2026-12-26
---

## Statement

PROVED for wave packets. CHECKED in this discrete form. Take a finite weighted set of mass $E$ with nonnegative weights. In each of finitely many consecutive integer windows give a family of subsets for each of $h$ scales. At scale $s$, tests at distance at least two in window index intersect in mass at most $D_s\ge0$. There are exceptional sets $A_i$ with $\sum_i w(A_i)\le 4hE$ such that every test in window $i$ at scale $s$ sees at most $2\sqrt{ED_s}$ outside $A_i$. Any further deletion preserves this conclusion.

## Why it works

At each scale take the still available part of a violating test, delete it from that window and both neighbors and charge the deletions to their respective $A_i$. For the selected parts let $M$ be total mass with multiplicity, $q$ their number and $m$ the multiplicity function. Neighboring selections are disjoint. Hence $M^2\le E\int m^2\,dw\le E(M+q(q-1)D_s)\le EM+M^2/4$ by the selection threshold. Thus $3M\le4E$. With $D_s=0$ the parts are disjoint, and $E=0$ is immediate. Each step removes a positive-weight pair. In the paper strict curvature restricts packets visiting two separated cells to one angular cap on each patch.

## Limits

The budget is per scale. No uniform bound on how often an individual packet is removed. The curvature estimate and the full broad and narrow induction were not checked.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Untested. A packet description of winding contributions could isolate exceptional slabs. Kill this use if the same large weight can stay in separated slabs (a static mode), or the sum over scales costs $\log D$ without compensation.
- Kakeya maximal conjecture (2026-12-26) — ARGUED, untested. Use two-ball direction control first. The price of the exceptional pieces must still be paid.
