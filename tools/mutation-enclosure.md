---
name: Certifying mutation finiteness by larger signed tables
does: A finite table closed up to signs and permutations certifies every principal subquiver of every representative.
use_when: Many orientations and smaller diagrams sit inside a few expensive mutation classes.
kind: computation-to-proof
field: Quiver mutation
status: proved
checked: Codex checked equivariance, restriction, and the orbit size bound directly
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/felikson-shapiro-tumarkin-mutation-finite.html §7, EK 2.38, 2.41, 2.49 and Theorem EK 2.15
found: 2026-12-28
---

## Statement

PROVED. For an integral skew-symmetric matrix $B$ on $r$ vertices let $\mu_k$ negate row and column $k$ and elsewhere add
$$[b_{ik}]_+[b_{kj}]_+-[-b_{ik}]_+[-b_{kj}]_+,\qquad [a]_+=\max(a,0).$$
Suppose a finite table $\mathcal T$ of such matrices has, for each $B\in\mathcal T$ and $k$, a witness $\mu_k B=\epsilon P C P^t$ with $C\in\mathcal T$, permutation matrix $P$ and $\epsilon=\pm1$. Every $s$-vertex labelled principal submatrix of a member, up to sign and relabelling, has finite mutation class.

CHECKED. A bound on the number of labelled outputs is $2|\mathcal T|\,r!/(r-s)!$. To certify a family of inputs give one signed injection into a table member for each permitted orientation, or each orbit under diagram symmetries.

## Why it works

CHECKED. The update term changes sign under simultaneous sign reversal and uses only the triple $i,k,j$. Thus permutation carries the mutation vertex along, and restriction commutes with mutation at a retained vertex. Lift a word on the small diagram to the large one. After each table lookup transport the injection by the returned permutation and multiply signs. Counting injections gives the bound.

## Limits

An arbitrary subgraph can delete edges between retained vertices and need not inherit the update. Closing a table proves containment without proving that every entry is reached. The exceptional tables and the separate exclusion by one-vertex extensions in §8 were not replayed.

## Tried on

- Yang–Mills mass gap (2026-12-28) · ARGUED. No direct use. In a proposed table of boundary tensors, first check whether restricting the boundary commutes with each update. Summing over even one omitted coupled site can spoil this. A finite table at one cutoff gives no uniform estimate.
