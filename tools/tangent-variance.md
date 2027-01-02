---
name: Brascamp–Lieb on the range of a moving projection
does: Control variance with curvature only along the projected gradients of the tests.
use_when: A measure charges faces of different dimensions and conditioning on the face loses the variation of its mean.
kind: decay-and-gaps
field: Dirichlet forms
status: proved
checked: CHECKED the inverse on the two subspaces and order of the regularizations by hand.
source: https://arxiv.org/pdf/2612.37162v1 §5.1, Lemma 5.3 through Prop. 5.6, pp. 43–44 and §3
found: 2026-12-28
---

## Statement

PROVED. In finite-dimensional Euclidean space let $V\ge0$ be finite convex, $0<\int e^{-V}<\infty$, $d\nu\propto e^{-V}dy$. Suppose $D^2V\ge2aQ(y)\,dy$ as matrix-valued distributions, $a>0$, where $Q$ is an orthogonal projector locally constant off finitely many lower-dimensional polyhedral sets. Every bounded Lipschitz $f$ with $Q\nabla f=\nabla f$ almost everywhere satisfies
$$\operatorname{Var}_\nu f\le(2a)^{-1}\int|\nabla f|^2\,d\nu.$$
In particular, if $P$ is metric projection onto a closed polyhedral cone with $DP=Q$ almost everywhere, apply this to $f=U\circ P$ for bounded $C^1$ functions with bounded derivative. The left side is variance under $P_\#\nu$, and the integrand is the squared tangential derivative on the face hit. This pays for changing faces too.

## Why it works

CHECKED. Add $\tau|y|^2$ before symmetric mollification at scale $\epsilon$. CITED smooth Brascamp–Lieb bounds variance by the gradient form of the inverse Hessian, bounded above by $(2aQ*\rho_\epsilon+2\tau I)^{-1}$. This is bounded by $I/(2\tau)$ and the unnormalized density by $e^{-V}$. Let $\epsilon$ vanish first. The inverse becomes $Q/(2a+2\tau)+(I-Q)/(2\tau)$. Only now kill the second term and let $\tau$ vanish. In the paper, integrating a linear normal penalty over normal cones produces the desired face weights.

## Limits

An arbitrary mixture of face laws need not have such a convex lift. A normal component of the gradient, or a negative singular Hessian on a seam, invalidates the argument. I did not verify the limiting infinite-profile diffusion construction.

## Tried on

- Yang–Mills mass gap (2026-12-28) — ARGUED. Test the scalar projection of a single SU(2) staple conditional before considering common coordinates for a block. The Haar contribution is convex there, with the opposite sign for U(1). A loop depending on the omitted color direction kills the scalar reduction for general tests. The local mixture calculation in [slice affinity](slice-affinity.md) keeps the missing angular term. A joint lift remains open. A sampling gap alone would still need a comparison to physical time.
