---
name: Folding long braid relations into paths
does: Realizes arbitrary finite braid lengths by products satisfying only commutations and length-three braids.
use_when: A construction is available for simply laced diagrams and must handle longer alternating relations.
kind: construction
field: Artin groups
status: proved
checked: Codex checked the reversal argument by following strands and the incomplete-block failure.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/crisp-paris-tits-conjecture.html §5, DJ 1.22–1.25 and §6
found: 2026-12-28
---

## Statement

**PROVED** in DJ 1.22–1.25. Let $M$ be a Coxeter matrix on $S$, with $0$ standing for infinity. For $s\ne t$ and $m_{st}\ne2$, put $\ell_{st}=m_{st}-1$ for a finite braid length and $2$ for infinity. Take a positive integer $N$ divisible by all these widths. Make $N$ copies $(s,i)$, $0\le i<N$, of each label. For each such pair join $(s,i)$ to $(t,j)$ exactly when $|i-j|=1$ and $\lfloor i/\ell_{st}\rfloor=\lfloor j/\ell_{st}\rfloor$. There are no other edges.

Assign elements of any monoid to the vertices, commuting on distinct nonedges and satisfying $aba=bab$ on edges. The products over the copies of each label then satisfy all finite braid relations of $M$.

## Why it works

Each complete two-label block is two mutually commuting paths on $m-1$ vertices, alternating in label. On a path identify vertex $i$ with the adjacent swap at position $i$ in $m$ strands (number from 1). The alternating layers of odd and even swaps, $m$ layers starting either way, reverse all strands.

**CHECKED** each strand moves in one direction until it encounters an end, waits one layer, then moves in reverse. A strand initially moving right from $i$ moves $m-i$ steps out and $i-1$ back, ending at $m+1-i$. The other direction gives the same endpoint. The layers contain $\binom m2$ swaps in total, so both words are reduced. **CITED** Matsumoto's theorem connects them by braid moves alone. Reorder commuting paths and blocks to assemble the identity.

## Limits

No inverses are used. Incomplete blocks fail even for $m=3,N=1$, where distinct commuting group elements need not obey a three-braid. Infinite diagrams need a common multiple for this uniform construction. The result alone gives no injectivity. I did not replay the Coxeter word theorem.

## Tried on

- Yang–Mills (2026-12-28) — **ARGUED, no use seen.** Wilson plaquette factors have no such adjacent braid identity.
