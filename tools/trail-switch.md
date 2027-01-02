---
name: Switching occurrences to lift a tournament trail decomposition
does: Transport every attainable multiset of directed trail lengths backwards through a triangle-removing move.
use_when: Swapping two vertex names globally fails but individual occurrences can be paired by common neighbours.
kind: comparison
field: Graph theory
status: proved
checked: CHECKED by hand the two position degrees, compatibility of forced swaps and termination potential.
source: https://arxiv.org/pdf/2612.36766v1 §4 pp. 15–17 Lemma 4.1 and proof of Theorem 1.8
found: 2026-12-29
---

## Statement

PROVED. In a finite tournament $D$ fix $u\to v$. For all $x$ with $v\to x\to u$ reverse those two arcs, leaving $u\to v$ unchanged. Call the result $D'$. Every partition of the arcs of $D'$ into directed trails (no repeated arc, vertices may repeat) can be converted to one of $D$ preserving each length.

## Why it works

CHECKED. In the new trails make a vertex for each occurrence of $u$ or $v$, keeping both ends of a closed trail as separate positions. For each common predecessor direct an auxiliary edge from the occurrence receiving its arc to $u$ to that receiving its arc to $v$. For each common successor direct one from the occurrence sending to it at $v$ to that sending at $u$. Each occurrence has in- and out-degree at most one.

In $D'$ every other neighbour lies on $u\to x\to v$. Mark the two positions on $u,v$ for that pair and mark both ends of the direct arc. All marks have indegree zero, so each path or cycle component has at most one. Switch $u,v$ throughout each component marked by a reversed pair. This exchanges common arcs in pairs, restores exactly the required orientations and never touches the direct arc. Arc uniqueness follows by this partition.

To reach a transitive tournament, repeatedly choose $u$ of largest outdegree on a triangle, $v$ its successor. For $c$ reversed pairs the squared outdegree sum grows by $2c(d_u^+-d_v^+)+2c^2>0$.

## Limits

ARGUED. Trail endpoint labels can change. Switching only some backward two-paths leaves potential mark conflicts. No check of the separate small-order enumeration.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED no direct use. A four-valent flux constraint may force several switches in one component, invalidating the path argument.
