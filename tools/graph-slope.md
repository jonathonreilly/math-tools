---
name: Rank separation by uncrossing graphs
does: Lower-bound the worst intertwining defect against an irreducible representation without averaging over the group.
use_when: The group may be infinite and small changes of dimension may destroy stability.
kind: rigidity
field: Representation theory
status: proved
checked: CHECKED the invariant-subspace slope, uncrossing gain and finite-chain union bound by hand.
source: https://hexagonmath.org/2612.09694v1 §2, Separation, graph lemma
found: 2026-12-29
---

## Statement

PROVED. For any field, group $\Gamma$, irreducible representation $\rho$ on a $d$-dimensional $V$, representation $\sigma$ on an $n$-dimensional $U$, $0<n<d$, and injection $i:U\to V$,
$$r=\sup_g\operatorname{rank}(\rho(g)i-i\sigma(g))\ge nd/(n+d).$$
For $d=n+1$, identify $U$ with a hyperplane. Compress each $\rho(g)$ by extending its restriction on $U\cap\rho(g)^{-1}U$ to any automorphism of $U$. The multiplicative defect has rank at most two for every pair, yet the worst rank distance to any genuine $\sigma$ is at least $nd/(n+d)-1$.

## Why it works

Use the graph $A$ of $i$ in $\sigma\oplus\rho$. All translates meet $A$ in dimension at least $n-r$. For invariant $W$, projection onto $V$ is zero or onto. In the latter case $\dim W\ge d>n$ forces a vertical vector and hence the whole vertical summand. Thus $\dim(A\cap W)\le n\dim W/(n+d)$ in both cases.

Take lists of subspaces of mean dimension $n$ with mean intersection dimension at least $n-r$ against every translate. Maximize mean squared dimension to within $\epsilon$. Replacing $P,Q$ by intersection and sum preserves feasibility and increases the sum of squares by $2(\dim P-t)(\dim Q-t)$ with $t=\dim(P\cap Q)$. Reach a chain by integrality. Double it with a translate and uncross corresponding entries. CHECKED. The mean-square gain bounds the fraction moved by that element, hence is below $\epsilon$. There are at most $n+d+1$ distinct entries. Choosing one mover for each nonfixed entry bounds the exceptional fraction by $(n+d+1)\epsilon$. Apply the invariant slope and let $\epsilon$ tend to zero. Compression loses one rank, and testing a product costs two hyperplane conditions.

## Limits

Requires a supremum over the whole group. A small generating-set defect alone does not suffice. Rank ignores the size of nonzero singular values.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. Diagnostic only for an attempted gauge-equivariant reduction. Test the first irreducible block cut by a rank truncation. If the truncated representation is to intertwine with uniformly tiny relative rank error, this inequality can rule it out. It says nothing about the Boltzmann weight of that block.
