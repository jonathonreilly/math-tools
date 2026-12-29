---
name: Common frames from low-rank distance constraints
does: Upgrade almost complete cross adjacency to fixed triples serving every point, including exceptional points.
use_when: Each query may miss a small fraction of a class, but deleting the union of all misses looks too expensive.
kind: rigidity
field: Discrete geometry
status: proved
checked: CHECKED by Codex on the rank deletion loss and the two defective parts obstruction.
source: https://github.com/peilinliu66-dev/erdos-223-diameters/blob/b37fce8146d096193932a3ff1eeb9dd8a9030bd5/diameter-all.pdf §§3–4, Lemmas 4, 6 and Proposition 7, pp. 5–8
found: 2026-12-28
---

## Statement

PROVED in Proposition 7. Take $p\ge2$, $d=2p$ or $2p+1$ and $n$ distinct points in $\mathbb R^d$. Adjacency means distance one. Suppose disjoint parts $A_j$ have size at least $n/p-B$, each point misses at most $n/p+B$ in the whole set including itself, and each member of a part misses at most $B$ in each other part. Here $B\ge1$ is integral and $B=o(n)$ with $p$ fixed. For all sufficiently large $n$ there are triples $T_j\subset A_j$ mutually complete across parts such that every original point is adjacent to all triples with at most one exceptional index.

## Why it works

Set $L=(6p+6)B$. Two parts with more than $L$ misses for $x$ would each have more than $L-2B$ neighbors of $x$. Greedily take three neighbors and one miss in each, and three points in each other part, enforcing all cross edges. At most $(3p+2)B$ candidates are blocked per part. Subtracting squared cross distances twice makes the direction spaces mutually orthogonal. Each spans at least a plane since it lies on a sphere. In either special part a plane would put all four on a circle, and its three neighbors determine the identical distance-one circle section about $x$. Thus two parts require three dimensions each, exceeding $d$.
 
For each $j$ take the lifts $(x,\|x\|^2,1)$ of all queries with at most $L$ misses there. Keep a basis and remove its misses from $A_j$. CHECKED the functional $(v,a,b)\mapsto a-2y\cdot v+(\|y\|^2-1)b$ vanishes on every lift for each surviving $y$. Only $(d+2)L$ deletions are needed. Choose triples greedily, losing at most $3(p-1)B$ more candidates. This second operation works for any incidence defined by vanishing of a matrix of rank $r$, with loss $rL$.

## Limits

Approximate zeros need conditioning of the basis. Allowing two extra dimensions defeats the dimension contradiction. I did not audit all subsequent extremal counts or small orders.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED test exact finite-dimensional boundary constraints. The useful loss is rank times misses. If an exact character expansion requires growing rank at fixed physical precision, or only approximate orthogonality is known, this transfer fails. No direct use established.
- Unit-distance problem (2026-12-28) — ARGUED look for a dense core with a bounded rank distance relation. The minimum-degree assumption has no automatic analogue for sparse planar examples.
