---
name: Turn a spectral Poincaré comparison into tensor network identities
does: Replace all-pair equality constraints by a finite menu of local identities on a connected graph with an explicit quadratic load bound.
use_when: Spectral distances obey a quadratic graph inequality but separate paths congest the edges.
kind: local-to-global
field: Tensor networks
status: conditional
checked: Codex derived the unweighted finite graph version with rounding and index cost. The required spectral Poincaré estimate is an input.
source: https://github.com/anthropics/formal-math/blob/main/vp-vnp/paper.pdf pp. 41–43, Definition G.1 and Theorem G.2, with A.6
found: 2026-12-22
---

## Statement

**PROVED** for specified weighted norms in the source. **CHECKED** Euclidean version. On a connected finite simple graph $(V,E)$ with at least two vertices let $P$ be all unordered vertex pairs. Work over a field with tensors on $V$. A wire $W_{uv}$ is $\sum_{i=0}^1 e_i\otimes e_i$ on $u,v$ and trivial elsewhere. For every nonnegative normalized multiplicative tensor functional subadditive on sums of local linear images, define $d_{uv}=\log_2\varphi(W_{uv})$. Assume a common $C>0$ satisfies $\|d_P\|_2\le C\|d_E\|_2$ for all these functionals.

There is an integer $a_1>0$ and a finite menu of integer pair-load vectors $\sigma$ with the following properties. For any nonnegative integer vector $n$ and integer $t\ge1$ with $\|n\|_2\le t a_1$, some $\sigma$ dominates $n/t$ coordinatewise. For each such menu vector the tensor $\prod_{p\in P}W_p^{\sigma_p}$ is exactly a sum of local linear images of edge tensors $\prod_{e\in E}W_e^{l_{i,e}}$ indexed by $i$. The summand index can be given a common binary code length $\lambda$ with
$\|l_i+\lambda{\bf1}_E\|_2\le 2Ca_1$
for every $i$. All local maps together use coefficients in a finitely generated subring.

## Why it works

Take a large integer $a$ and all $\sigma_x=\lceil ax\rceil$ for nonnegative unit-ball $x$ on pairs. They are finite in number and have norm at most $a+\sqrt{|P|}$. On edges take all $\lceil y\rceil$ with $y\ge0$ of norm at most $C(a+\sqrt{|P|})$. The log cost of a wire product is the dot product of loads with $d$. Cauchy–Schwarz and the hypothesis bound the pair cost by the largest edge cost, using $y$ parallel to $d_E$. The entries of $d$ are nonnegative by restriction to the scalar unit.

By [weighted cover duality](weighted-cover.md) one sufficiently large common $q$ represents each $q\sigma_x$ as above with at most $2^{\epsilon q}$ summands. Each $l_i$ adds $q$ rounded edge loads. Put $a_1=aq$, $\lambda=\lceil\epsilon q\rceil+1$. Its total norm costs at most
$q(C(a+\sqrt{|P|})+\sqrt{|E|})+\lambda\sqrt{|E|}$.
Choose $a$ large, then $\epsilon$ small and $q$ large. Use $x=n/(t a_1)$ to obtain domination. Send the same code on every edge and test local agreement at each vertex. Connectivity enforces one global index. There are finitely many coefficients.

## Limits

This is a sum of algebraic identities and may involve signs. It need not route data along any single set of paths. A doubling of the Euclidean budget on a fixed graph says little about a sequence of graphs unless constants are uniform. Code bits must be charged before iteration.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED, untested as bookkeeping only.** In a finite representation truncation, inspect the sum of absolute node-map norms for a single rerouting. Exponential norm growth defeats a rank-only strategy even before passing to the cutoff limit.
