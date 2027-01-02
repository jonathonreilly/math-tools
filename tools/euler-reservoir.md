---
name: Splitting an Euler trail with two added vertices
does: Realize any two positive prescribed lengths after a balanced directed extension.
use_when: An induction leaves one connected trail and two unassigned lengths with compatible endpoint imbalances.
kind: construction
field: Graph theory
status: proved
checked: CHECKED by hand the residue cases and connectivity of the unused arcs.
source: https://arxiv.org/pdf/2612.36766v1 §3.1 pp. 7–9 Lemma 3.1 and Proposition 3.2, undirected variant §2
found: 2026-12-29
---

## Statement

PROVED. A finite digraph on $n$ vertices partitioned equally into $P,N$ has an open Euler trail $T=u_0\cdots u_t$ from $P$ to $N$. Add vertices $a,b$, the arc $ab$, paths $axb$ for $x\in P$ and $bya$ for $y\in N$. For every $1\le l\le t+2n$ the enlarged arcs partition into open directed trails of lengths $l,t+2n+1-l$.

## Why it works

PROVED recipe. For $l=1$ take $u_0b$. For $2\le l\le t+2$ take the $l-2$ prefix ending at $x$. Append $xb u_t$ if $x\in P$ and $xab$ otherwise (concatenate at $x$). For longer lengths write $l-t-1=4q+r$, $0\le r<4$. Make a circuit $Q$ at $a$ of $q$ successive paths $ax_i b y_i a$ using distinct $x_i\in P\setminus\{u_0\}$ and $y_i\in N\setminus\{u_t\}$. In order of residues take
$$Q\,a u_0\,T,\quad T\,u_t a\,Q\,ab,\quad T\,u_t a\,Q\,a u_0 b,\quad T\,u_t a\,Q\,a u_0 b u_t.$$
Repeated join symbols indicate only one vertex.

## Limits

CHECKED. $q\le n/2-1$. In the short cases all old vertices retain an added incidence and the hubs are joined by $ab$ or by an intact two-arc path. In the long cases the circuit uses both added incidences of each visited old vertex. The surviving hub edges are connected via $ab$ or the unused path through $u_0$. Four initial imbalances become two, so the complement has an open Euler trail. This uses weak connectivity on nonisolated vertices. The construction does not prescribe both pairs of endpoints independently.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED no use seen. Adding two universal vertices changes the interaction graph.
