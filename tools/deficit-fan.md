---
name: Path and fan bounds with a degree deficit
does: Convert a minority of marked high-degree vertices into a long path with prescribed ends or a large fan to a boundary.
use_when: Deleting or contracting a boundary destroys a degree-majority hypothesis.
kind: local-to-global
field: Extremal graph theory
status: proved
checked: CHECKED the end-block contraction and recovery of lost attachment edges by hand.
source: https://arxiv.org/pdf/2612.37165v1 §2, Lemmas 2.1 and 2.2, pp. 5–6
found: 2026-12-28
---

## Statement

PROVED. In a finite simple 2-connected graph mark $a\ge1$ vertices of degree at least $r$ other than specified distinct ends $x,y$. Leave $b$ other nonend vertices unmarked. There is an $x$–$y$ path of length at least $r-(b-a+1)_+$.

For $A$ of size at least two and a component $U$ of $G-A$ containing $a\ge1$ marked vertices of degree at least $k$ in $G$, with $b=|U|-a$, there is a fan centered in $U$ with at least two distinct ends in $A$, otherwise in $U$, of at least $k-(1+b-a)_+$ total edges. Arms meet only at their center.

## Why it works

CITED Li–Ning gives the path when $a>b$. Otherwise contract $b-a+1$ times. Pick an unmarked nonend $v$. In $G-v$ choose a neighbor $u$ inside an end block away from its cut vertex (any neighbor if 2-connected). Such a neighbor exists by connectivity after deleting the cut vertex. Contract into $u$, retaining its marks. CHECKED deleting the merged vertex leaves a connected graph, other deletions commute with contraction, and each marked degree loses at most one. Lift the resulting path inserting the contracted edge only when necessary.

For the fan put $t=\max_{v\in U}|N(v)\cap A|$. Replace $A$ by adjacent ends. If $t=1$, split attachments at one boundary vertex versus all others. Otherwise join the first end to maximizers and the second to every attaching vertex. Deleting any interior vertex leaves each remaining component attached. The loss is at most $(t-2)_+$. Lift the two ends to distinct neighbors in $A$, center at the first internal vertex, and add $t-2$ spare arms when $t\ge2$.

## Limits

The deficit uses designated vertices only. Two-connectivity and the availability of distinct ends matter. I did not independently verify Theorem E or the subsequent cycle case analysis.

## Tried on

- Yang–Mills mass gap (2026-12-28) — ARGUED. No direct use seen. The length of an unweighted path supplies no estimate of a signed Wilson surface sum.
