---
name: Graph-sensitive ground states at a uniform gap
does: Encode edge sets in two-qubit interactions so a small edge overlap forces a uniform separation of gapped ground states.
use_when: The number of distinguishable low-energy states across models matters more than counting Hamiltonian parameters.
kind: construction
field: Quantum Hamiltonian complexity
status: proved
checked: CHECKED the quadratic-form estimate and excitation-sector error by hand. No replay of the asymptotic simulation theorem.
source: https://hexagonmath.org/2612.08249v1 §2 pair-flip block and resolvent proposition, §3 tensor packing
found: 2026-12-26
---

## Statement

PROVED. Let $E$ be a simple graph with $m>0$ edges on $K$ labelled vertices and no isolates. On computational basis subsets $S$ put diagonal energy $(|S|+e_E(S))/4$ where $e_E(S)$ counts contained edges. For each edge join $S$ disjoint from it to $S\cup e$ with real symmetric amplitude $-\theta/\sqrt m$, $\theta=1/200$. Then the ground state $g_E$ is simple, gap at least $1/5$, and for a second such graph on the same vertices with $m$ edges and overlap at most $m/2$,
$$|\langle g_E,g_{E'}\rangle|\le 1-1/2000000.$$
Disjoint copies multiply overlaps and keep the minimum gap.

## Why it works

CHECKED. Exclude the empty vector from the basis. Each paired cross term costs at most $\theta |v(S)|^2/m+\theta |v(S\cup e)|^2$. Summing charges at most $\theta(1+e_E(S))$ per nonempty word, leaving at least $49/200$. The vacuum mixes with the normalized edge sum $b_E$ by $-\theta$, hence ground energy $\lambda<0$ and the second eigenvalue is at least $1/5$ by min–max.

Write $g_E=c|0\rangle+v$, $c>0$. The compressed resolvent has norm at most 5, so $\|v\|\le5\theta c$ and the vacuum equation gives $|\lambda|\le5\theta^2$. Acting on $b_E$ leaves diagonal $3/4$ and a four-excitation error of norm at most $\sqrt6\theta$ since there are at most six ordered pairs per four-set. Therefore
$$\|v-\alpha b_E\|\le17\theta^2,\qquad\alpha=\theta c/(3/4-\lambda)\in[\theta,4\theta/3].$$
The two leading vectors differ by at least $\theta$ since $\langle b_E,b_{E'}\rangle\le1/2$. Subtract both errors and use the positive real overlap (vacuum components dominate) to get the claim.

## Limits

Gap and packing require this specific diagonal penalty and normalization. This does not say that a fixed Hamiltonian has many low states. The full paper also nets localized encodings and bounds collisions by a Gram estimate.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no direct use. The comparison needs a distinguished reference vector with coercivity on its entire orthogonal complement, already a substantial missing input. Counting distinct actions would not count states at one coupling.
