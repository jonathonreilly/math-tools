---
name: Square-root averaging of successively centered symmetries
does: Turn a convex mean of commutator energies into the energy of one bounded, approximately variance-one observable.
use_when: The ingredients need not commute and a later construction can test against the full earlier algebra.
kind: construction
field: Operator algebras
status: proved
checked: CHECKED by Codex by expanding the cyclic fourth moment and integrating both clipping tails.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Tracial-projection-methods-and-uniform-property-Gamma-September-23-2026/paper.pdf — §10, exact moments and clipping (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Tracial-projection-methods-and-uniform-property-Gamma-September-23-2026/build/sections/10_unital_averaging.tex#L265-L391)
found: 2026-12-26
---

## Statement

PROVED algebraic step. In a unital $C^*$-algebra $D$ with a tracial state $\tau$ and unital subalgebra $A$, suppose selfadjoint unitaries $r_i$ for $1\le i\le M$ satisfy $\tau(br_i)=0$ for every $b\in C^*(A,r_1,\ldots,r_{i-1})$. For weights $\beta_i\ge0$, $\sum\beta_i=1$, put $z=\sum\sqrt{\beta_i}\,r_i$ and $\|y\|_2^2=\tau(y^*y)$. For $a,b\in A$,
$$
 \tau(bz)=0,\quad \tau(bz^2)=\tau(b),\quad
 \|[z,a]\|_2^2=\sum_i\beta_i\|[r_i,a]\|_2^2,\qquad
 \tau(z^4)\le3-2\sum_i\beta_i^2 .
$$
Clip the spectrum of $z$ to $[-R,R]$ for $R>0$, producing $d$. Commutator energy cannot increase. For $\|b\|\le1$ in $A$ the first two coefficient identities incur errors at most $3/R^3,3/R^2$ respectively.

## Why it works

Cyclicity kills a word with a single occurrence of its last index, including each mixed commutator term. For the partial sum $X$ before $r=r_i$, the six two-$r$ words in $(X+\sqrt{\beta_i}r)^4$ give four traces $\tau(X^2)$ and two $\tau(XrXr)$, the latter bounded in modulus by $\tau(X^2)$. The one- and three-$r$ words vanish. Sum $6\beta_i\sum_{j<i}\beta_j+\beta_i^2$ to get the fourth moment bound.

CHECKED for powers $h=1,2$ the absolute pointwise clipping loss is bounded by $|s|^4/R^{4-h}$. Multiplication by a contraction costs at most the trace of the absolute loss. For the energy apply the scalar Lipschitz inequality to joint spectral calculus of left and right multiplication by $z$ on tracial $L^2$.

## Limits

Each trace must satisfy the same centering conditions. Pairwise orthogonality alone leaves the fourth-moment words with three earlier letters uncontrolled. Before clipping the norm bound can grow as $\sqrt M$. The paper builds the symmetries separately in its ultrapower. That existence theorem was not rechecked.

## Tried on

- Yang–Mills (2026-12-26). ARGUED try reflections with small average energy in a transfer algebra. Centering against earlier observables and a trace compatible with the transfer weights are both required. A common sign reused on different links fails centering immediately. No direct use seen.
