---
name: Low-degree approximation through shared random tree permutations
does: Approximate a bounded vector correlation by a low-degree function of the level orientations independently of the sample count.
use_when: Many coordinates use the same random maps and any small query set branches at few levels.
kind: bound
field: Probabilistic combinatorics
status: proved
checked: CHECKED by Codex via the centered tensor decomposition and the singleton index count
source: https://arxiv.org/pdf/2612.40672 §§4–6, Lemmas 9–12
found: 2026-12-26
---

## Statement

PROVED. Let $X=(\mathbb Z/b)^L$, $b\ge2$, $L,n,t,k\ge1$ integers. For $S\subseteq[L]$ draw $t$ independent permutations with digit $j$ given by $u_{j,x_{<j}}\pm x_j$ (plus on $S$), with independent uniform offsets per input prefix, level and permutation. Draw $n$ independent uniform words $X_i$ and independent uniform indices $C_i\in[t]$, independent of the maps, and put $Y_i=T_{C_i}(X_i)$. For any fixed functions $F,G:X^n\to\mathbb R^m$ with pointwise norm at most one, $p(S)=\mathbb E\langle F(X),G(Y)\rangle$ differs uniformly from one multilinear polynomial in the bits of $S$ of degree at most $2k$ by at most $\eta=b^L k^{2k}/t^k$. Thus if $|p(S)|\le a$ on $|S|\le2k$, then $|p([L])|\le\eta+(a+\eta)\sum_{j\le\min(L,2k)}2^j\binom Lj$.

## Why it works

CHECKED. Condition first on all permutations. The conditional operator is $M^{\otimes n}$ with $M$ the average pullback. Decompose by which coordinates have mean zero. Dropping terms with at least $2k$ active coordinates costs at most $\rho^{2k}$ by orthogonality and Cauchy–Schwarz, for $\rho=\|M|_{1^\perp}\|$. Expand the centered trace of $(M^*M)^k$. Singleton indices have zero expectation. At most $t^k k^{2k}$ strings survive, each trace bounded by $b^L$. Every retained summand tests at most $2k$ fixed words at a time. Only first-split levels matter since flipping a one-child level can be undone by translating offsets. At most one split level is added per new word. Average and use Boolean inclusion–exclusion to obtain the displayed sum.

## Limits

ARGUED. Useful only when the error survives extrapolation. Averaging the maps before tensorizing destroys the dependence. I did not verify the asymptotic distortion optimization.

## Tried on

- Yang–Mills (2026-12-26) ARGUED · No direct use. Independent labels conditioned on random maps have no identified counterpart for Wilson links.
