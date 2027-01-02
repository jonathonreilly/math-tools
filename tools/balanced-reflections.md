---
name: Uniformly many reflection partners at every early shift
does: Choose short integer lists with about the same number of binary reflection choices across a growing interval of shifts.
use_when: A construction needs both upper and lower control on how many paths coincide at each depth.
kind: construction
field: Combinatorial number theory
status: proved
checked: Codex · verified the overlap functions, small-center correction and simultaneous concentration
source: https://hexagonmath.org/2612.09401v1 §3, counting reflections before the formal iteration
found: 2026-12-29
---

## Statement

PROVED · Let $K$ be a large integer, $P=\lceil\log K\rceil$ and $R$ a positive integer comparable to $\log K$ with fixed comparison constants. There are $O(\log^3 K)$ finite lists in $[1,4K+2]\cap\mathbb Z$. For independent uniform choices $x_i$ from the lists $I_i$, with probability tending to one, simultaneously for every odd $D$ between $3$ and $2K+1$,
$$\#\{i:D-x_i\in I_i\}=R+O(R^{3/4}+R/P+1).$$
Each such choice may be reflected independently without changing $x_i^2-Dx_i$. For $D\le1$ no partner is possible.

## Why it works

CHECKED · Start at the first odd $c>P^2$. Use $R$ copies of the integer interval of even length $l=2\lceil c/(2P)\rceil$ centered at $c/2$. Move $c$ to $c+l$ and include the first center beyond $2K+1$. The overlap probability is the tent $(1-|D-c|/l)_+$. Successive widths have ratio $1+O(1/P)$. Between consecutive centers the two main tents sum to $1+O(1/P)$ by checking endpoints. At most one extra tent contributes, by $O(1/P)$. Below the first center fill each positive deficit in expected count down to integer precision using copies of $\{(D-1)/2,(D+1)/2\}$. Each such list works at only that odd $D$.

There are $O(P\log K)$ large centers and $O(P^2)$ small ones. Control the $R$ samples at each large center on a grid of $O(R^{1/4})$ uniform quantiles, keeping cuts on both sides of an atom. Binomial concentration gives error $O(R^{3/4})$ with failure exponentially small in $\sqrt R$ per grid point. Monotonicity extends this to all subintervals and only a bounded number of large centers matter at any shift.

## Limits

Odd $D$ prevents a fixed point. The construction counts available reflections, not the size of every fiber of an arbitrary function of the coordinates. The paper needs further formal variables and arithmetization to preserve the intended distinctions.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) No application identified. The quadratic reflection is a symmetry of the engineered integer labels. Wilson weights on adjacent plaquettes do not provide independent partner choices.
