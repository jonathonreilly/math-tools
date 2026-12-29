---
name: Quantising a classical r-matrix by a normalized twist
does: An invariant symmetric part permits an all-orders formal R-matrix with the prescribed linear term.
use_when: A Lie bialgebra is coboundary and the multiplication on its enveloping algebra should stay fixed.
kind: construction
field: Lie bialgebras
status: proved
checked: Codex checked both linear terms and the triangular specialization
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/etingof-kazhdan-quantization.html §§3–6, EG 3.6, EG 2.3 and EG 2.10
found: 2026-12-28
---

## Statement

PROVED. Let $k$ be a commutative $\mathbb Q$-algebra, $\mathfrak g$ a Lie algebra over $k$, $U=U_k(\mathfrak g)$ with primitive coproduct $\Delta$. Let $r\in\mathfrak g^{\otimes2}$ satisfy
$$[r_{12},r_{13}]+[r_{12},r_{23}]+[r_{13},r_{23}]=0,\qquad [\Delta x,t]=0,\quad t=r+r_{21},$$
where the invariance condition is in the diagonal adjoint action on the Lie tensor square for all $x$. Use the canonical images in $U$ in the following formulas. Then there exists $G\in(U^{\otimes2})[[h]]$, constant term $1$, both partial counits $1$, such that the usual algebra $U[[h]]$ admits the Hopf coproduct and universal R-matrix
$$\Delta_G(a)=G\Delta(a)G^{-1},\qquad R=G_{21}\exp(ht/2)G^{-1}=1+hr+O(h^2).$$
The induced cobracket is $x\mapsto[x,r]$. Tensor products of series are completed in $h$. No dimension bound is required.

## Why it works

PROVED. Use a parameter-one associator, deforming modules with both action and coaction to avoid dualizing an infinite-dimensional Lie algebra. The canonical such structure from $r$ on the regular module gives a twist cancelling the associator on three legs. CITED. The twist equation and conversion to a Hopf algebra are imported steps in §6.

CHECKED. Write $G=1+hg+\cdots$. Matching $R$ requires $g_{21}-g=r-t/2$. The skew linear term of the coproduct is $[g-g_{21},\Delta x]=[\Delta x,r]$ by invariance. If $t=0$, $R_{21}R=1$ by cancellation to all orders.

## Limits

Solving the linear equation does not solve the twist equation. I did not reconstruct the associator descent or the all-orders construction. The theorem gives no convergence radius, positivity or bounded operator.

## Tried on

- Yang–Mills mass gap (2026-12-28) · ARGUED. No direct gap use. A formal cancellation proposed for a Wilson transfer kernel would first have to converge on the physical representation space. Discard any inference from fixed-order matching alone.
