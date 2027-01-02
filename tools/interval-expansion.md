---
name: Simultaneous amplification of interval coverage
does: Expand a finite set of integer slots to multiply its coverage of every interval up to saturation.
use_when: A partial schedule meets a fraction of each interval demand and jobs can reuse slots.
kind: construction
field: Scheduling and combinatorics
status: proved
checked: Codex proved the general integer factor and a matching one-slot lower example by hand.
source: https://arxiv.org/pdf/2612.36657v1 §§4.2–4.3 pp. 13–14 for factor three
found: 2026-12-28
---

## Statement

PROVED for \(r=3\), CHECKED here for all integers \(r\ge1\). For finite \(Z\subset\mathbb Z\) there is \(Y\supseteq Z\), \(|Y|\le(2r-1)|Z|\), satisfying simultaneously on every finite integer interval \(I\)
\[
 |Y\cap I|\ \ge\ \min\{|I|,r|Z\cap I|\}.
\]
Intersect with any fixed horizon containing \(Z\) if only its subintervals matter. For preemptive jobs with release–deadline windows and no machine capacity limit inside active slots, this raises fractional coverage \(p_j/r\) to demand \(p_j\le|I_j|\).

## Why it works

Process each original slot exactly once in any order, adding the nearest \(r-1\) as yet unused slots on **each** side. If \(I\) is not full, choose a final missing point \(z\) in it. Every original point in \(I\) to its left must have placed all its right additions strictly before \(z\), which was always available. Points to its right use their left additions. All these new slots are distinct. CHECKED sharpness for a single original slot follows from the length-\(r\) intervals starting and ending there, both of which must be filled.

If \(|Z|\le K\) and all \(p_j\le K/2\), retain a cyclic window of \(K\) ordered expanded slots, or all if fewer. For nonnegative gains some choice keeps at least \(1/[2(2r-1)]\) of the covered gain. A particular consecutive run of \(p_j\) slots fits at least \(K-p_j+1\) starts.

## Limits

The cyclic order is on the selected slots. Jobs need not run contiguously in physical time. A capacity constraint between jobs invalidates the final application.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no direct use. Adding favourable times cannot manufacture missing correlation estimates.
