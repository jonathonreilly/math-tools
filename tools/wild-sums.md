---
name: Shared zero in a difference-set coloring
does: Use a single additive design to make every color four-cycle free even after adding a common matching.
use_when: A shared set of edges can be represented by one value of the endpoint sum.
kind: construction
field: Extremal combinatorics
status: proved
checked: CHECKED by the reader, unique differences and the extra edge charge.
source: https://arxiv.org/pdf/2612.40025 §4.1, Theorem 4.4, pp. 15–18
found: 2026-12-26
---

## Statement

**PROVED** Let $N=k^2-k+1$ and suppose $D\subset\mathbb Z/N$ has size $k$ with exactly one ordered difference for each nonzero element. On $K_N$ leave all pairs $\{x,-x\}$ wild ($x\ne0$). There is a $k$-coloring of all other edges in which each color, enlarged by all wild edges, is $C_4$-free. **CITED** Singer supplies $D$ when $k-1$ is a prime power.

## Why it works

**CHECKED** The translates $D-a$, $a\in D$, all contain zero and partition the nonzero residues after deleting zero. Use color $a$ when $x+y\in D-a$. If distinct vertices $x,z$ share a neighbor $y$ in the enlarged color, the unique representation of $x-z=(x+y+a)-(z+y+a)$ determines $y$. Odd order gives only one unpaired vertex.

**CHECKED** Conversely for any such wild coloring on $n$ vertices the degree sum of some enlarged color is at least $[n(n-1)+(k-1)2\lfloor n/2\rfloor]/k$. Each color has $\sum_v d_v(d_v-1)\le n(n-1)$ by the same neighbor test, hence degree sum at most $n(1+\sqrt{4n-3})/2$. The shared-edge charge is essential.

## Limits

The difference condition buys uniqueness and complete coverage together. A mere Sidon set may leave unassigned sums. I did not check every rounding case of the published upper bound.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — No use seen for the Wilson pressure. Excluding four-cycles gives no estimate of their weights on a lattice.
- **ARGUED** Multicolor $C_4$ Ramsey numbers (2026-12-26) — to enlarge the host, test whether extra sums can be assigned without creating repeated common neighbors. Open beyond the design sizes.
