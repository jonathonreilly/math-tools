---
name: Finite actions isolating a prime-order fixed-point class
does: Build compatible local permutation actions whose nontrivial fixed sets see just one global torsion class.
use_when: Burnside contributions from different cyclic subgroups have opposite signs in a graph of groups.
kind: construction
field: Subgroup growth
status: proved
checked: Codex verified orbit sizes, edge multiplicities and the fixed fraction.
source: Hexagon 2612.05914v1 [Lemma 3.1, proof of Theorem 1.1, pp. 5–6, Proposition 2.1](https://hexagonmath.org/pdf/2612.05914v1#page=5)
found: 2026-12-22
---

## Statement

PROVED. Let $G$ be the fundamental group of a finite connected graph of finite groups with vertex groups $A_v$, edge groups $E_e$ and injective edge maps. Fix $P\le G$ of prime order $\ell$. Write $k_A$ for the number of subgroups of $A$ conjugate to $P$ in $G$, $k=\max_v k_{A_v}$, $d=\mathrm{lcm}_v|A_v|$. There is a $G$-set $\Omega$ of size $kd$ on which each nontrivial finite subgroup $D$ fixes exactly $d$ points if conjugate to $P$, and none otherwise.

For infinite $G$, if $a_n$ counts subgroups of index $n$, this yields
$$\limsup_{n\to\infty}\frac{\log a_n}{n\log n}\ \ge\ -\chi(G)-\frac{\ell-1}{k}\chi(N_G(P)),$$
where $\log0=-\infty$ and $\chi$ for virtually free groups is $(1-r)/m$ for a free subgroup of rank $r$ and index $m$.

## Why it works

CHECKED. At each $A$ take one $U$ per local conjugacy class above $P$, using $d/[N_A(U):U]$ copies of $A/U$. Each orbit has $[N_A(U):U]$ points fixed by $U$. The copies occupy $d[A:N_A(U)]$ points. Add $(k-k_A)d/|A|$ regular orbits. All counts are integral. Upon restriction to an edge, stabilizers are trivial or of order $\ell$. Fixed counts divided by the edge normalizer index give all nonfree multiplicities. Total size supplies the rest. The actions therefore glue along a tree and the remaining edges act by chosen conjugating bijections.

In the difference of edge and vertex orbit counts Burnside gives the identity contribution $-|\Omega|\chi(G)$. The only other contribution is $-(\ell-1)d\chi(N_G(P))$ by the fixed-subtree formula. Proposition 2.1 maximizes this normalized difference.

## Limits

The prime-order assumption prevents smaller stabilizers from contributing additional classes. The set need not be transitive. I did not verify the uniform arithmetic lattice counts or replay the selected Lean lemmas.

## Tried on

- **Yang–Mills (2026-12-22)** ARGUED, no direct use. Fixed-point isolation in finite stabilizers does not isolate a contribution in Haar-integrated Wilson weights.
