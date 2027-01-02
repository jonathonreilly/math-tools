---
name: Upper envelopes on a reversible staircase
does: Evaluate affine maxima during a two-way geometric sweep with logarithmic queries and constant-time undo.
use_when: Each transition maximizes over the whole frontier or exactly the points the next insertion removes.
kind: bound
field: Computational geometry
status: proved
checked: Codex checked the breakpoint test, nested overwrites, slopes and accounting, including 10162 exact comparisons with full scans. The geometric dynamic programming recurrence is imported.
source: https://arxiv.org/pdf/2612.37472v1 Observation 4.3 and Lemmas 4.4–4.6, §§4–5, PDF pp. 5–9, Table 1
found: 2026-12-29
---

## Statement

PROVED · On an exact real RAM, a stack of at most \(m\ge1\) affine functions with slopes strictly increasing from bottom to top supports push and evaluation of the maximum at any real \(z\) in worst-case \(O(\log(m+1))\), pop in worst-case \(O(1)\), and uses \(O(m)\) space. Pop requires a nonempty stack. The empty maximum is \(-\infty\). Reflect the argument for decreasing slopes.

PROVED · Use this in a planar sweep with distinct abscissas and ordinates. At corner \(u=(p_x,q_y)\) keep the points \(r\) strictly southeast of \(u\) with no point strictly inside the rectangle \(ur\). They increase in both coordinates from left to right. In a column \(q\) move \(p_x\) downwards in value. At a step with \(p_y<q_y\) scan the left prefix \(r_y<p_y\), pop it, then push \(p\) on the left. Otherwise one can maximize over the entire frontier by evaluating
\[
 (r_y-q_y)z+r_x(q_y-r_y)+w(r,q)\quad\text{at } z=p_x .
\]
The row sweep increases \(q_y\) with \(p\) fixed. If \(q_x>p_x\), scan and pop the right suffix \(r_x>q_x\) and push \(q\) at right. Otherwise query the lines \((r_x-p_x)(z-r_y)+w(p,r)\) at \(z=q_y\). In either orientation the value is rectangle area plus a weight known on insertion. For \(n\) points, \(O(n)\) sweeps with \(O(n)\) steps each cost \(O(n^2\log n)\) time and at most \(O(n^2)\) space.

## Why it works

CHECKED · Store only the exposed lines on nonempty open intervals in a prefix \(L[1..s]\). Compute the increasing breakpoints \(d_i=L_{i-1}\cap L_i\) as abscissas on demand. The new steepest line minus the old envelope strictly increases. Retain the first line if present and exactly the following lines with new value strictly below the old value at their left breakpoint. Find the last retained index \(j\) by binary search, using \(j=0\) for an empty stack. Log \((j,s,L[j+1])\), including dormant data or an empty sentinel. Overwrite that single cell, set \(s=j+1\), leave the suffix alone. Undo in reverse order. For a query take the last breakpoint at or before \(z\), or line one if none.

CHECKED · Starting with \(0,z-1,2z-4\), the push \(3z+1\) erases both visible bends. Pushing \(4z-10\) writes over the dormant third line. Saving only the visible length loses it. The two undo records restore both bends. In the sweep each scanned point pays once on removal. A new point dominates exactly the scanned segment, so no buried point can return while it remains in the quadrant.

CITED · The paper uses an earlier orthoconvex area recurrence. The acceleration needs just the two candidate types above. A fixed lower height restriction can be enforced by filtering insertions in each row.

## Limits

An arbitrary subinterval may be scanned repeatedly, and a changing old weight invalidates the logged envelope. A push must respect the slope order of the full stack. The complexity counts exact intersection comparisons.

CHECKED · A [deterministic stack test](../work/2026-12-23/b20/spot-check.py) with capacity 50 made 10,162 exact comparisons to scanning the active lines, including every current bend after each operation. See the first line of the output. The error later in that log is in a separate floating-point spin test.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) — No ordered frontier with these deletion rules is apparent for a Wilson slab. A three-point transition with an interior candidate surviving the next insertion already breaks the scan accounting. No application identified.
