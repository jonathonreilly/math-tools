---
name: Forcing bipartiteness by balancing terminal labels
does: Obstruct a six-edge partition by making its local incidence counts force a global two-coloring.
use_when: A cyclic gadget has surviving states but a branching skeleton constrains their multiplicities.
kind: counterexample
field: Extremal graph theory
status: proved
checked: CHECKED by Codex by regrouping all partitions of three incidences and eliminating counts
source: https://arxiv.org/pdf/2612.40746 §6, Lemmas 6.1–6.2
found: 2026-12-26
---

## Statement

PROVED. Given a finite simple bridgeless connected cubic graph $S$, replace each edge by two parallel branches between new terminals $u,v$ and attach the old endpoints by one edge each. Each branch is a fresh $K_{3,3}$ with one edge $xy$ removed and $ux,yv$ added. A partition into connected six-edge sets implies $S$ bipartite, even though the new edge count $22|E(S)|$ is always divisible by six.

## Why it works

CHECKED. Old vertices are at distance at least seven. Label each incidence by how many internal edges accompany its attachment. The two labels on a block sum to $2\bmod6$ by its 20 edges. Pair $(1,1)$ is impossible since the two branch remainders would each need a multiple of six. Thus pairs are $02,35,44$ up to order. Grouping the three attachments at an old vertex into parts with label sum plus group size six gives only $003,045,225,555$. Write their counts as $A,B,C,D$. Pair balance gives $2A+B=2C$ and $A=B+C+3D$. Hence $3B+6D=0$. Only the first and third types remain and each edge joins opposite types.

## Limits

ARGUED. This is a necessary condition. A feasible label table does not by itself construct the internal partitions.

## Tried on

- Yang–Mills (2026-12-26) ARGUED · No use seen without exact forbidden label pairs.
