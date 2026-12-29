---
name: Forcing a cross edge by two incompatible block exchanges
does: Derive adjacency of two blocks from uniform minimal isolation size and a local absence of short cycles.
use_when: Replacing three centers creates four indispensable vertices and a table of possible redundant centers.
kind: local-to-global
field: Graph domination
status: proved
checked: CHECKED by Codex by tracking private edges and the residual independent set
source: https://hexagonmath.org/2612.07455v1 §4.1–4.2, three-center, kill-set and no-gap lemmas
found: 2026-12-28
---

## Statement

PROVED. In a finite simple graph of girth at least seven and minimum degree at least three let $D$ be efficient, meaning the closed neighborhoods of its vertices partition the graph. Assume all inclusion-minimal independent sets $S$ with $V\setminus N[S]$ independent have equal size. Write $C_d=N(d)$ for the open blocks. If distinct $a,b\in C_d$ have neighbors $x\in C_e,y\in C_f$ for distinct $d,e,f\in D$, there must be an edge between $C_e,C_f$. This is an intermediate implication under the hypotheses eventually contradicted in the paper.

## Why it works

Assume that edge is missing. For every $z\in C_e-\{x\}$ and $w\in C_f-\{y\}$ replace $d,e,f$ by $a,b,z,w$. Between blocks there is at most one edge by girth. The new set is independent, leaves only independent uncovered vertices, and has size $|D|+1$. The additions cannot be removed because $ax,by,ze,wf$ would respectively be uncovered. A redundant old center $h$ must have all neighbors hit by the additions. There are only three source blocks, forcing exactly three neighbors, hit by $z,w$ and one of $a,b$.

Color the table entry by that last choice. Either every row has an $a$ witness or a whole row has $b$ witnesses, covering every column. In the first case choose one witness $h_z$ per row and let $u_z$ be its neighbor hit by $z$. The centers are distinct by block uniqueness. Remove $d,e$ and all $h_z$, adding $a$ and all $u_z$. This saves one vertex. The second case is symmetric.

## Limits

CHECKED. Two chosen $u_z$ cannot touch by the five-cycle through $e$. Possible uncovered vertices are $C_d-\{a\}$, $e$ and the third neighbors of the removed centers. Two third neighbors touching give a triangle or five-cycle through their witnesses in $C_f$. The other pairs are excluded by efficiency and block uniqueness. Thus minimizing the smaller set contradicts uniformity. I did not replay the authors' Lean files or the final degree cases.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no direct use. The proof needs a partition into stars with at most one interblock edge. Even elementary square plaquettes violate the girth hypothesis.
