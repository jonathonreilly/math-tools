---
name: Backward pruning of nested recovery balls
does: Find a common terminal estimate by discarding histories that agree at a reliable observation.
use_when: Pairwise feasible metric balls can have empty joint intersection but possible paths have ordered checkpoints.
kind: local-to-global
field: Fault-tolerant measurement
status: proved
checked: CHECKED by Codex by following deletion times and rederiving the common point in a geodesic metric
source: https://doi.org/10.5281/zenodo.25649431 §3.1 pp. 7–8 and path implementation pp. 15–16
found: 2026-12-26
---

## Statement

PROVED, abstracted. In a geodesic space or shortest-path graph with integral data, fix origin o and finitely many histories i. Each has nested closed balls \(B_{i,0}\subseteq\cdots\subseteq B_{i,W+1}\), first ball \(B(x_i,r_i)\). At each time \(1\le j\le W\) some histories are designated clean. All clean balls then have the same center. Define \(e_i=d(o,x_i)-r_i\). If every pair with \(e_i+e_k>0\) shares a clean time, the final balls have a common point of distance at most \(\max_i(e_i)_+\) from o. For integral excesses it suffices that each history misses at most \(a(h-e_i)\) clean times, \(a,h\) positive integers, \(W\ge a(2h-1)+1\).

## Why it works

CHECKED. At each time in decreasing order keep only the smallest clean ball among the currently active clean histories, leaving the unclean ones alone. Each discarded ball contains its representative at that time. Further deletions occur earlier, so tracing from a survivor's initial ball through the chain uses only forward inclusions. Survivors share no clean time and have pair sums at most zero. If all excesses are nonpositive use o. Otherwise go distance \(e_i\) toward the one positive center. Every other survivor has slack at least that large. The count criterion follows by a union bound.

## Limits

The sweep requires all candidate histories or a valid compression of them. Concentricity at shared times is essential. The source's cubic path algorithm assumes supplied candidates, distance operations and prefix information. No end-to-end complexity check here.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. Coarse conditional distributions need neither common centers nor nested certainty sets.
- Robust state estimation (2026-12-26) — ARGUED, untested when sparse corruptions spoil overlapping observation windows. Reject if clean windows still fail to identify the center.
