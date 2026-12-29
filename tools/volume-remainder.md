---
name: Subtracting the exact volume before estimating a multiplier
does: Closes a constrained gradient comparison by turning a multiplier error into a higher-order displacement term.
use_when: Two graphs have equal nonlinear weighted volume but the comparison equation contains the linearized constraint.
kind: bound
field: Geometric measure theory
status: proved
checked: CHECKED by Codex the localized comparison, mean-flux subtraction and absorption by hand.
source: https://arxiv.org/pdf/2612.41126v1 §4 Lemmas 4.3–4.4, especially (4.35)–(4.39), pp. 18–21 and §6 p. 28
found: 2026-12-26
---

## Statement

**PROVED** in the graph problem. **CHECKED** sufficient abstract form. On a ball $B_R\subset\mathbb R^n$, $0<R\le1$, let $u,v\in W^{1,2}$ have the same trace and $\|u-v\|_\infty\le KR$. Let $\omega$ be a nondecreasing modulus bounding the variation of a measurable density $f(x,t)$ in its second argument, with $f\ge c>0$ and bounded on the relevant range. Require
$$\int_{B_R}\int_{v(x)}^{u(x)} f(x,t)\,dt\,dx=0.$$
Let $a$ have Lipschitz gradient (constant $L$) and be uniformly convex with modulus $\mu>0$. Suppose $\operatorname{div}Da(Dv)=\lambda f(x,v)$ weakly. Put $E=(\fint|Du-Dv|^2)^{1/2}$, $J=(\fint|Du-(Du)_{B_R}|^2)^{1/2}$, with averages on $B_R$. If $\fint(a(Du)-a(Dv))\le A^2+\mu E^2/4$ for $A\ge0$, then
$$R|\lambda|\le C(E+J),\qquad E\le C'(A+\omega(KR)J)$$
when $\omega(KR)$ is sufficiently small depending on $n,c,L,\mu$. The constants depend only on these parameters.

## Why it works

**CHECKED.** Test the equation by a nonnegative cutoff equal to one on the half ball with gradient at most $4/R$. Subtract the constant flux $Da((Du)_{B_R})$ inside the gradient pairing. Cauchy–Schwarz and the lower density bound give the first inequality. The weak equation and convexity then give
$$\mu E^2/4\le A^2+|\lambda|\left|\fint f(x,v)(u-v)\right|.$$
Subtract the matched volume under this last average. The new integrand is $\int_v^u(f(x,v)-f(x,t))dt$, bounded by $\omega(KR)|u-v|$. Poincaré gives a price $C\omega(KR)(E+J)E$. Absorb the square and use Young's inequality on the mixed term.

## Limits

The equality of volumes and the scale-dependent sup bound both matter. The freezing estimate giving $A$ is a separate step. The paper uses Young's inequality on $|u-v|^\alpha a_\Phi(Dv)$ to obtain a squared error of order $R^{2\alpha/(2-\alpha)}$ and bootstraps the initial regularity. I did not check the initial regularity or the full matrix-anisotropy estimates.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) — Untested as a cancellation device for matching two effective actions under one fixed coarse observable. Test whether the *same* multiplier applies and the observable integrals agree exactly on both volumes. An unmatched extensive first variation destroys the gain. No such Wilson comparison is known here.
