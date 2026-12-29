---
name: Inserting two odd vertices by changing the root
does: Add two outside vertices to a tree while preserving all old degree parities and keeping the new degrees at most three.
use_when: Two vertices have large combined neighborhood in an existing tree and old degrees are constrained.
kind: construction
field: Extremal graph theory
status: proved
checked: CHECKED by Codex. Verified the cut orientation argument and a small obstruction below the threshold.
source: https://hexagonmath.org/2612.09657v1 §4, lemma on adding two vertices.
found: 2026-12-28
---

## Statement

PROVED. Let $T$ be a finite tree with $m\ge2$ vertices in a simple graph. For two distinct outside vertices $y,z$ let $Y,Z$ be their neighbor sets in $T$. If $|Y|+|Z|\ge m+2$, a tree on $V(T)\cup\{y,z\}$ exists with either two new leaves and one old leaf raised to degree three, or new degrees one and three and every old degree unchanged. All unspecified degrees are unchanged. Adjacency of $y,z$ is unnecessary.

## Why it works

CHECKED. A common leaf suffices. Otherwise all common neighbors $M=Y\cap Z$ are internal. If neither set contains an edge, at least $2|M|$ forest edges go from $M$ to the outside of $Y\cup Z$, contradicting the size hypothesis. Subdivide a $Z$-edge by $z$ and root there. An arc $p\to q$ from $Y$ to $Z$ permits deleting $pq$ and adding $zq,yp$. Absent success, at most one arc goes from $M$ to $Y\setminus Z$. Indeed for two, subdivide the one with shallower parent by $y$ in the original tree. The other still points away from this root, now from $Z$ to $Y$, enabling the same move. Each common neighbor has a different child, none in $Z$ and at most one in $Y$. Thus $m\ge |Y\cup Z|+|M|-1$, impossible.

## Limits

CHECKED. At $m=2$ a combined count of two can fail. Give each newcomer just a different old endpoint as neighbor and no mutual edge. The only spanning path changes both old parities. I did not check sharpness at $m+1$ or replay the Lean proof of the full Ore theorem.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no use seen. Even-degree loop constraints in a bounded-degree lattice do not provide the dense neighborhood hypothesis.
