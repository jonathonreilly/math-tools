---
name: Cancelling mixed flux by a moving space coordinate
does: Eliminate both quadratic mixed terms of a two-speed conservation law while retaining conservative form and transported entropy inequalities.
use_when: The linearized speeds separate and a quadratic interaction obstructs a stability estimate for primitives.
kind: comparison
field: Hyperbolic conservation laws
status: proved
checked: Codex checked the quadratic expansion, weak change of variables and convexity formula.
source: https://hexagonmath.org/2612.07596v1 §2.2, cancellation of the mixed derivative
found: 2026-12-28
---

## Statement

PROVED — In the two-component setting of the paper take a $C^4$ flux $f$ near zero with $f(0)=0$, $Df(0)=\operatorname{diag}(\ell_1,\ell_2)$, $\ell_1<\ell_2$. Let $u$ be a bounded weak solution of $u_t+f(u)_x=0$ on a time strip over $\mathbb R$ with a Lipschitz potential $U_x=u,\ U_t=-f(u)$. For each $j$ let $i$ be the other index. Choose the row $c$ by
$$c_j=-\partial_{ij}f_i(0)/(\ell_i-\ell_j).$$
Work on a small convex ball with $1/2\le\rho=1+cu\le2$. In $y=x+cU$, set $p=u/\rho$, $F(p)=f(u)-p\,c f(u)$, $u=p/(1-cp)$. Then $p_t+F(p)_y=0$, $DF(0)=Df(0)$, $\partial_{12}F(0)=0$ and the pure quadratic derivatives are unchanged. A convex $C^2$ entropy pair $(\eta,q)$ whose inequality holds is carried to $(E,q-Ecf)$ with $E=\eta(u)/\rho$.

## Why it works

CHECKED — The space map is bi-Lipschitz and onto on each slice, with a jointly Lipschitz inverse by bounded time derivative. The pullback of $U$ by the inverse has derivatives $p,-F$. This follows almost everywhere by the Lipschitz chain rule, so commuting distributional derivatives proves the equation. Test the entropy inequality by $\psi(t,x+cU)$ for nonnegative smooth compactly supported $\psi$, using smooth approximation, and change variables $dy=\rho\,dx$. Convexity follows from the perspective $(1-cp)\eta(p/(1-cp))$. Compatibility follows by differentiating to get $D_p E(I-pc)=D_u\eta-Ec$.

CHECKED — For $A=Df(0)$ the new quadratic term added to $f(p)$ is $Ap(cp)-p(cAp)$. Its component $i$ adds $(\ell_i-\ell_j)c_jp_i p_j$. Genuine nonlinearity at zero, if present, survives.

## Limits

The allowed state ball shrinks when the speeds approach one another. For three speeds a single $c_j$ must meet several prescriptions and the construction generally fails. To compare solutions one must also align the additive constants of their potentials. This check does not establish the subsequent uniqueness theorem.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No direct use seen. A two-speed conservation law for the seam has not been supplied. Gauge fixing alone gives no analogue of the positive conserved coordinate density.
