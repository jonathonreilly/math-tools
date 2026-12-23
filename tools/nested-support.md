---
name: Separating disjoint supports by charging nested maximal monomials
does: Build a shallow decision tree for disjoint low-degree supports and bound the energy it can remove adaptively.
use_when: Two functions cannot both be nonzero on a configuration but no fixed coordinate witnesses their separation.
kind: rigidity
field: Analysis of product spaces
status: proved
checked: CHECKED by Codex for the backward choice of nested sets, orthogonality on leaves and the contradiction constant.
source: [140 · separating tree and revealment](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000140-aaronson-ambainis-proof/tex/supports.tex#L1-L85) [140 · one-sided weights](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000140-aaronson-ambainis-proof/tex/certificates.tex#L17-L34)
found: 2026-12-22
---

## Statement

**PROVED.** On a finite product with independent full-support coordinates let $a,b$ be vector-valued functions with disjoint supports and interaction degrees at most $A,B\ge1$ respectively (sums of terms on at most that many coordinates). There is a deterministic decision tree of depth at most $\pi^2 A^2 B/2$ on each leaf of which one function vanishes identically.

For a Hilbert-valued $a$ of degree at most $d$, write $a=\sum_S a_S$ for its orthogonal product decomposition, where $a_S$ depends on $S$ and is centered in every one of its coordinates. Set $I_i(a)=\sum_{S\ni i}\mathbb E\|a_S\|^2$. For the random queried set $Q$ of **any** decision tree,
$$
\mathbb E\left\|a-\sum_{S:S\cap Q=\varnothing}a_S\right\|^2
\le d\sum_i\Pr(i\in Q)I_i(a).
$$
In particular two functions of squared $L^2$ norm one and degree at most $d\ge1$, each with all $I_i\le 1/(15d^4)$, have intersecting supports.

## Why it works

**PROVED.** On a live subcube choose a scalar real linear functional on $a$ and normalize it to give $p\in[-1,1]$ attaining one at some $x$. Apply the one-sided [Chebyshev selector](overlap-selector.md) to $(1-p)/2$, double the weights and cap them at one. They total at most $\pi^2 A^2/2$ and give weight at least one to the changed coordinates of any zero of $a$. Any inclusion-maximal nonzero component $F$ of $b$ can produce a point with $b\ne0$ by changing only $F$ from $x$. Indeed applying every centering operator in $F$ to $b$ leaves just $b_F$, independent of outside values. Therefore every such $F$ carries weight at least one.

Accumulate the weights at their current rates until some free coordinate reaches one. Query all such coordinates, restrict, and recompute rates without resetting other totals. A maximal component after restriction is contained in some earlier maximal component because centering free coordinates commutes with restriction. Choose the last live component and trace a nested chain **backwards**. Its initial set has size at most $B$ and receives charge at rate at least one throughout. No coordinate receives more than one, so elapsed time is at most $B$. This proves the depth bound.

**CHECKED.** At each fixed degree $j$, conditional on a leaf, terms hit by the queries have free degree below $j$ and are orthogonal to surviving terms of degree $j$. The latter retain their original squared norms there. Thus the expected lost square at that degree equals $\sum_{|S|=j}\Pr(S\cap Q\ne\varnothing)\mathbb E\|a_S\|^2$. Union bound, then Cauchy–Schwarz over the $d$ nonconstant degrees. If a separating tree of depth $D$ kills $a$ on probability at least half, each such leaf costs at least $1-D\delta$ in lost square for $\delta=\max_i I_i(a)$. Exchanging $a,b$ if needed, $(1-D\delta)/2\le dD\delta$ contradicts $(2d+1)D/(15d^4)\le\pi^2/10<1$ with the common influence cap.

## Limits

Degree is in independent coordinates. The leaf argument uses the original product law on unqueried coordinates. Approximate disjointness needs another argument. The upper bound on depth need not give an efficient method to compute the weights.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open as a veto.** On a finite independent conditional color class, test whether two alleged exactly disjoint sector amplitudes are normalized, low degree and diffuse in the above sense. The result forbids all three properties together. If the sectors require global loop products or are only approximately disjoint the test stops. No direct mass-gap implication.
- **ARGUED · influence bounds.** The note leaves a quantitative gap for the polynomial compatibility problem between a sufficient order $d^{-4}$ and examples at order $(\log d)^2/d^2$. The loss from Cauchy–Schwarz across degrees is a concrete place to look.
