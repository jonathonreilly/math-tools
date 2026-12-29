---
name: Antisymmetry of finite capture ranks
does: Halve the candidate state space of a directed pursuit game and subtract all immediate wins from a time bound.
use_when: The digraph has no opposite arcs and both players may wait.
kind: counting
field: Combinatorial games on graphs
status: proved
checked: Codex checked the common-destination case and the count after leaving the source.
source: https://hexagonmath.org/2612.06930v2 §3 strict antisymmetry and oriented upper bound
found: 2026-12-26
---

## Statement

PROVED. On a finite loopless digraph with no bidirected edge, let $R(c,r)$ be optimal capture time in cop turns from $(c,r)$ with complete information, cop first, each player able to stay or follow one outgoing edge, capture at coincidence. At most one of $R(c,r),R(r,c)$ is finite for $c\ne r$. If the cop has a start winning against every initial robber position it is the unique source $h$. For $n\ge3$ vertices, $m'$ arcs away from $h$ (both endpoints in $V\setminus\{h\}$), and worst capture time $T\ge2$ from $h$,
$$T\le\binom{n-1}{2}-m'+2.$$

## Why it works

CHECKED. If the robber points to the cop, stay when the cop waits and otherwise follow to the vacated vertex. This preserves the arc forever. A mutually winning pair of minimal rank sum therefore has both ranks at least two. Play each optimal first cop move as the robber response in the reversed game. Their destinations cannot coincide since from that common site the other player could have stayed and applied the arc defense. Distinct destinations lower both ranks, impossible. A winning start thus has no incoming arc and cannot reach any other source. On a longest optimal play the cop must leave the source (waiting lets the robber wait). No one returns. Among remaining unordered pairs, $m'$ already have rank one and ranks $2,\ldots,T-1$ each use another.

## Limits

A reverse arc destroys the defense. The bound need not be attained. Separate evidence is needed for the conjectured leading constant. No exhaustion of small graphs checked.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. A reflection-symmetric transfer relation explicitly allows reversal.
