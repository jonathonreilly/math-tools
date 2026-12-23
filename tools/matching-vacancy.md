---
name: Single-vertex influence in colored matchings
does: Bound the change in one distant vacancy probability after forbidding an additional vertex.
use_when: Edges of every color form a matching and a prescribed multiset of colors must be placed without overlap.
kind: comparison
field: Random matchings
status: proved
checked: Codex checked the deletion recursion, the partner multiplicity and both numerical margins by hand.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000098-sum-of-permutations-indifferentiable/sum-of-permutations-indifferentiable.pdf §10.2, Lemma 10.3, p. 19
found: 2026-12-22
---

## Statement

**PROVED**. The paper uses a complete graph or complete bipartite graph on $2L$ vertices decomposed into perfect matchings. **CHECKED** the argument needs only a simple graph with each color a perfect matching on these vertices. Fix an integer $1\le q\le L/128$, a forbidden set $U$ and a set $R$ of labeled requests with prescribed colors, $|U|+2|R|<2q$. Uniformly choose one edge per request of the specified color, all disjoint and avoiding $U$. Let $C$ be the union of $U$ and the chosen edges. Write $\Phi[U,R]=\mathbb E\Phi(C)$.

For $v\notin U$, if adding one vertex to a set of size below $2q$ changes a normed-space observable by at most $c$, then
$$
 \|\Phi[U+v,R]-\Phi[U,R]\|\le1.03c.
$$
For $\Phi=1_{\{y\notin C\}}$, $y\ne v$, the bound improves to $1.1\mu/L$ if every color appears at most $\mu$ times, $\mu\ge1$.

## Why it works

**CHECKED**. Given the other edges, a request has at least $L-2q$ choices. Its probability $p_x$ of covering $v$ is at most $1.02/L$ and $\sum p_x\le1/126$. Condition on no hit or on the unique request $x$ hitting $v$. In the latter case remove $x$ and forbid $v$ and its color partner. After the direct cost of adding $v$, compare both laws with the one omitting $x$ and forbidding just $v$. Reintroducing $x$ costs two vertex changes and its old partner one. Thus a bound $B$ with one fewer request gives $c+3B/126$.

For vacancy the direct cost vanishes. A newly sampled edge hits $y$ with probability at most $1.02/L$. Among old partners only the single color of $vy$ can hit $y$, for at most $\mu$ requests. Thus the induction costs $(3B+1.02/L)/126+1.02\mu/L\le B$ at $B=1.1\mu/L$. The empty request set starts both inductions.

## Limits

Edges with the same endpoints in different colors would invalidate the last count. Uniformity conditional on the other edges is essential. The bound on one other site cannot be summed freely over the volume.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED**, no direct application. A spin-network expansion would need a positive sparse matching law and bounded partner multiplicity. Inspect one lattice vertex for signed recouplings before attempting a vacancy estimate.
