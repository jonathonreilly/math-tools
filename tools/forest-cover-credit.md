---
name: Matching a forest link with one forbidden exit
does: Keep a full internal matching while forcing enough matches to paid external vertices to cover a packing neighborhood.
use_when: A link has strict Hall surplus on independent sets and most internal edges are already paid for by a forest.
kind: counting
field: Extremal hypergraph theory
status: proved
checked: Saturation during augmentation and both deficit cases by Codex
source: https://github.com/Javilop/erdos-719/blob/7f5d93bf597e73842aaab81a0761ebf414db53ec/supplements/forest-covers/formal-apex/ARGUMENT.md §§2–5, matching observation and equations (1)–(3)
found: 2026-12-26
---

## Statement

PROVED core of the reduction. Let $G$ be a finite simple graph in which every nonempty independent set has more neighbors than vertices. Let $T=G[V]$ be a forest on $n$ vertices. Outside $V$ there are at most $p-h$ ordinary exits and at most two special exits, where $h,p$ are integers with $0\le h\le p$. Take a minimum vertex cover $C$ of $T$, $k=|C|$, $I=V\setminus C$ and $d=n-2k$. Forbid one ordinary exit if $p>h$ and one is available. There is a matching saturating $I$, using all of $C$ and $g\ge d-(p-h)+1$ special exits if $p>h$, or $g=d$ if $p=h$.

Suppose a construction after discarding ordinary matches earns score at least $2k+g+p+\ell-|B|-2$, with $|B|\le n+m+\delta-1$, $m\le\ell$, $\delta\in\{0,1\}$. Then its score is at least $h+\ell-m-\delta$ for $p>h$ and at least $p+\ell-m-1-\delta$ otherwise.

## Why it works

A forest matching of size $k$ exists by bipartite duality and crosses from $C$ to $I$ on every edge. Strict surplus survives deletion of one exit as Hall's condition. Augment starting at missed members of $I$. CHECKED. Every previously matched right vertex stays matched, so $k$ internal matches remain. The $d$ other matches have at most $p-h-1$ ordinary destinations when $p>h$. Substitution gives both score inequalities.

The source scores twice the number of triples packed minus pairs paid. In a link at $y$, rename each distinct missing short-path middle by one representative leaf. This keeps the induced graph a forest. Reserve the forest edges plus two pairs at $y$. Internal matches earn two, special matches at least one. Short and long leaf paths earn one and two respectively. A matched representative releases its two private path payments.

## Limits

The score premise needs the actual link geometry and disjoint pair choices. A deficit of one can remain, requiring local replacements. Strict surplus is essential to forbid an exit. I did not replay the linked formalization or verify the inherited link classification.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use seen. The lattice expansion has no such packing budget.
- Tuza's triangle covering conjecture (2026-12-26) · ARGUED. Look for links with a small feedback set and strict surplus. Test whether extra cycle edges exhaust the single saved payment.
