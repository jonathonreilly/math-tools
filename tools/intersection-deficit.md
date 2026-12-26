---
name: Bounding common transversals by the missing incidences
does: Bound the number of outside edges hitting a prescribed subfamily of a near-maximal intersecting family.
use_when: Two distinct hyperedges meet in at most one vertex and almost all points on an intersecting family have full degree.
kind: counting
field: Extremal combinatorics
status: proved
checked: CHECKED the degree argument, uniqueness case and a quadratic extension by hand.
source: https://arxiv.org/pdf/2612.39835v1 §6.1 (6.1), §6.2 Lemmas 6.2 and 6.3, PDF pp. 11–12
found: 2026-12-26
---

## Statement

Let $H$ be a finite linear $k$-uniform hypergraph, $k\ge4$, so every edge has $k$ vertices and any two distinct edges share at most one. Let $I$ be a pairwise intersecting family of edges with empty total intersection. Let $D\subseteq I$ have more than $k$ edges and put $h=k(k-1)+1-|I|$.

**PROVED.** $h\ge0$. For $h=0$ the family is a projective plane and no outside edge meets every member of $D$. For $h=1$ at most one outside edge does.

**CHECKED extension here.** For any $h$, at most $h^2$ edges of $H\setminus I$ meet all of $D$.

## Why it works

For any vertex $u$, at most $k$ members of $I$ contain it. Indeed they hit a member avoiding $u$ at distinct points. Counting other members along any $e\in I$ now gives
$$\sum_{u\in e}(k-d_I(u))=h.$$
If $h=0$ then every used point has degree $k$, so there are $|I|$ points. The number of point pairs covered is $|I|\binom{k}{2}=\binom{|I|}{2}$ with no repeats, giving the plane.

Suppose $t$ is an outside edge hitting $D$. For $u\in t$ choose $f\in D$ avoiding $u$. The members of $I$ through $u$ cannot hit $f$ at $t\cap f$, since then they would meet $t$ twice. Thus $d_I(u)\le k-1$.

**CHECKED.** Fix one $e\in D$. Only its at most $h$ deficient points can equal $u=t\cap e$. For each candidate $u$ fix a single $f_u\in D$ avoiding it, independently of $t$. Now $t\cap f_u$ must also be among at most $h$ deficient points. The two distinct points determine at most one edge by linearity. This gives the extension. The source uses the uniqueness case to force a singleton neighbor of a saturated pair of color classes in a five-cycle.

## Limits

CHECKED. Keep the same $D$ for every transversal. For instance remove one line of a plane of order $k-1$ and use its other lines as $I$. Choose two disjoint pairs on the removed line. Extend each pair with $k-2$ fresh vertices to a new edge. Each new edge meets $2(k-1)>k$ members of $I$ but the two targets differ, despite $h=1$. If $D$ is a pencil through one point, arbitrarily many new edges through that point can hit it. The requirement on $|D|$ can be replaced throughout by empty total intersection of $D$. No claim of optimality for the quadratic bound.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED. No direct use. A plaquette family around a fixed link is a pencil. The ordinary Wilson sum does not restrict its target families to have empty intersection and small deficit.
- Erdős–Faber–Lovász coloring problem (2026-12-26) — ARGUED. For small unresolved configurations, test whether many common external neighbors of a dense line-graph clique already violate $h^2$. This only handles nonstar cliques.
