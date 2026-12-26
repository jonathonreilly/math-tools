---
name: Averaged orthogonal cuts for overlapping ideals
does: Split a finite list of tests by ideal membership with a prescribed norm loss in the average.
use_when: The relevant ideals overlap and the tracial error can be chosen after the norm approximation.
kind: local-to-global
field: Operator algebras
status: proved
checked: CHECKED by Codex via the scalar product estimate and an explicit two-element orthogonalization bound.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Nuclear-dimension-and-Jiang-Su-stability-without-elementary-subquotients-September-23-2026/paper.pdf — §3, finite ideal slicing (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Nuclear-dimension-and-Jiang-Su-stability-without-elementary-subquotients-September-23-2026/build/sections/03_model.tex#L122-L258)
found: 2026-12-26
---

## Statement

PROVED. Let $A$ be nonzero, separable, nuclear and unital, $a_j$ positive contractions, $0<\gamma_j<1$ for $1\le j\le m$, $m,N\ge1$ integers. Put $x_j=(a_j-\gamma_j)_+$, $b_j=(a_j-\gamma_j/2)_+$, $I_j=\overline{A b_j A}$ (closed linear span). There are sequences of positive contractions $P_{S,t,i}$ indexed by $S\subseteq [m]$, $t\in[N]^m$ with the following properties as $i\to\infty$.

* They asymptotically commute with each $a\in A$. For fixed $t,i$ different $S$ give exactly orthogonal elements.
* Writing $P=P_{S,t,i}$, for $j\notin S$ we have $\|P^{1/2}x_jP^{1/2}\|\to0$. For $j\in S$, $P\in I_j$ and $P$ is Cuntz subequivalent to a finite direct sum of $b_j$ (a norm limit of compressions).
* For every $a\in A$,
$$
 \limsup_i\left\|a-N^{-m}\sum_{t,S}P_{S,t,i}^{1/2}aP_{S,t,i}^{1/2}\right\|
 \le(m/N)\|a\|.
$$

## Why it works

Take quasicentral approximate units $u_j$ for the ideals in the bounded sequence algebra modulo null sequences. Choose their representing sequences successively so they commute there with the earlier ones. They fix $x_j$. Use $N$ disjoint closed gaps in $(0,1)$. For each gap choose continuous lower and upper ramps, disjoint in support of nonzero values, summing to one outside the gap and at most one inside. Multiply the upper ramps for indices in $S$ and lower ramps for the rest, evaluating at $u_j$ with gap $t_j$. The upper ramp vanishes at zero, the lower at one. Summing in $S$ and averaging in $t$ factors as a product bounded below by $(1-1/N)^m\ge1-m/N$.

CHECKED the lift estimate. Cut a first almost orthogonal element $a$ to $(a-r)_+$ and change each remaining $b$ to $f(a)b f(a)$ with $0\le f\le1$, one up to $r/2$, zero from $r$ on. Since $(1-f(s))/s\le2/r$, the change costs at most $4\|ab\|/r$. Send $r$ to zero slowly and repeat finitely. Cutting beyond all distances to the required ideals makes membership exact by applying the quotient maps. A further vanishing positive cut gives the finite Cuntz multiplicities by the ideal criterion.

## Limits

There are $N^m$ choices of gaps. No uniform multiplicity in $i$ is asserted. Fix the stage before budgeting trace errors, as in [adaptive rank comparison](adaptive-rank-gap.md). CITED inputs include existence of quasicentral approximate units and the Cuntz ideal criterion. I did not check the later classification or conjugacy arguments.

## Tried on

- Yang–Mills (2026-12-26). ARGUED use shifted thresholds to separate several local exceptional sets. The cost $m/N$ and $N^m$ patterns fail a direct test with one threshold per plaquette as the mesh tends to zero. No use seen without prior compression to a bounded number of tests.
