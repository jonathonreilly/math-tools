---
name: Parity cuts for lifting a signed modular flow
does: Decide whether prescribed nonzero residues and integer port values lift to a bounded integer flow.
use_when: One must preserve residues across a decomposition and an ordinary integral flow argument loses signs.
kind: local-to-global
field: Signed graphs
status: proved
checked: Codex checked the factor encoding, port completion and closed obstruction count by hand.
source: https://arxiv.org/abs/2612.40142 §§3.1–3.2, pp. 14–18, Theorem 3.1 through Corollary 3.4
found: 2026-12-26
---

## Statement

PROVED. Take a finite connected signed multigraph with possible one-ended ports. At each incidence prescribe a residue in $\{1,\ldots,5\}$ summing to zero modulo 6 at each vertex. Across sign $\sigma=\pm1$ transmit by multiplication by $-\sigma$. Some ports also have a fixed representative $p$ of absolute value at most 5. Seek exact conservation with every magnitude in $[1,5]$.

For every $T\subseteq X\subseteq V$, negate all contributions at vertices in $T$, including fixed ones, changing signs of edges crossing $T$. Use positive residues $r$ on nonfixed ends. Compute
\[
B=\sum_{\delta X}r_X+2\sum_{\text{negative internal to }X}r+
\sum_{\text{fixed ports in }X}p+\sum_{\text{free ports in }X}r .
\]
For each component outside $X$ without a free port, transmit the indicated cut values from $X$, use fixed ports and any consistent internal representatives. Count in $q$ those for which the total of vertex sums divided by six is odd. A lift exists iff $6q\le B$ in every test.

In a closed 3-edge-connected graph with even sum of residues on negative edges, failure forces at least six pairwise nonadjacent vertex-disjoint unbalanced connected sets (each contains a negative cycle), each of exit weight four, weighting residues by $\min(r,6-r)$.

## Why it works

CHECKED. Selecting an end subtracts six. Demand at an old vertex is its initial sum divided by six. Keep negative edges and subdivide each positive edge by a vertex demanding one, enforcing complementary selections. Join $s>0$ free ends to one vertex with $s$ loops and demand $s$ or $s+1$ making total demand even. With $k$ free choices selected, half the remaining demand is an available integer loop count. CITED Tutte's factor criterion. PROVED pp. 15–17 move auxiliary vertices out of the deficient sets, giving deficiency $q-B/6$ plus at most one from the free component, absorbed by even parity.

CHECKED closed count. A violation costs at least 12 by parity. Each odd exterior component can contribute at most six minus the sum of positive cut representatives on the switched side. A positive contributor has even cost below six and at least three exits, hence cost four. A balanced one could be switched positive, forcing an odd multiple of six from exits of magnitude at most four in total. Each pays at most two, hence six are needed.

## Limits

The even-sum condition is essential to the count. Changing an internal representative changes the exterior sum by zero or twelve, so its parity is well-defined. I did not audit the full factor reduction or the long construction of suitable residues in §§9–23.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. Signed graph conservation cannot impose the SU(2) fusion multiplicities, and an abelian modular model already passes the test.
- Tutte's five-flow problem (2026-12-26) — ARGUED, open. Test the positive-edge subdivision at modulus five. The closed obstruction count loses the even-exit argument and consistent modular input is already a serious requirement.
