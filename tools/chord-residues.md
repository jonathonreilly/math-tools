---
name: Extracting noncrossing chords from a length divisor
does: Force either many distinct path lengths or a common divisor at most two by coloring starting positions.
use_when: A long path has many shortcuts but their savings may all share a hidden period.
kind: counting
field: Extremal graph theory
status: proved
checked: Reader verified the reversed path, the contraction and a weighted cyclic averaging improvement by hand.
source: https://arxiv.org/pdf/2612.40843 §2 Lemma 2.3 and §3 pp. 14–15. The weighted improvement below is a reader deduction.
found: 2026-12-26
---

## Statement

PROVED in the argument of §3. Take a simple undirected path $P=u_0\cdots u_t$ with $M\ge1$ distinct chords. Each chord joins nonconsecutive vertices. For all simple paths $Q$ between its ends in this graph put $A=\{t-|E(Q)|\}$, $g=\gcd A$. If $g>2$ then $|A|\ge1+\lceil M/3\rceil$. In particular a block with fewer savings has $g=1$ or $2$.

CHECKED improvement. With $n=g/\gcd(g,2)$ the same argument yields
$$|A|\ge1+\left\lceil M\,\frac{\lfloor n/2\rfloor}{n}\right\rceil\quad(g>2).$$

## Why it works

PROVED. One shortcut $(j,k)$ saves $k-j-1$. Two crossing shortcuts $j<p<k<q$ allow travel from $j$ to $k$, backwards on the interval to $p$, then directly to $q$. The saving is $p-j-1+q-k-1$. Subtract from the sum of the separate savings to obtain $2(k-p)$. Hence $p\equiv k\equiv j+1\bmod n$. The residues of left endpoints of crossing chords must be neighbors on the $n$-cycle. A three-coloring gives the first assertion. For $n=2$ use the single edge.

CHECKED. Rotate any independent set of $\lfloor n/2\rfloor$ residues uniformly through the $n$ positions, counting every chord, including all repeated starts. Some rotation keeps at least the displayed fraction. All retained chords are pairwise noncrossing.

PROVED. For $h$ noncrossing chords shorten the path by a shortest-span chord. No other endpoint lies strictly inside that span, by minimality or crossing. The remaining $h-1$ edges are still chords in the same order. Induction gives $h$ lengths on the shorter vertex set, all shorter than the original path. Restoring that path gives the extra length.

## Limits

CHECKED. At $g=2$ the two-step difference is uninformative. On the path through $0,\ldots,4$ the crossing pair $(0,3),(1,4)$ has savings set $\{0,2\}$ by bipartiteness and absence of a direct endpoint edge. The reverse segment also requires undirected travel.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No use apparent. Counting attainable lengths gives no activity bound and the cubic lattice has the exceptional parity.
- Cycle-length problems for Hamiltonian graphs (2026-12-26), PROVED use. Apply the dichotomy on disjoint arcs before [adding savings sets](moving-modulus.md). A block with fewer than three relevant vertices can be too small for a useful dichotomy.
