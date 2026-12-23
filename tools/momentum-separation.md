---
name: Separate branches with a fast base-dependent scale
does: An exponential factor separates coincident fiber momenta by their covectors in a base direction.
use_when: A generating family gives an immersion with multiple critical points over one base point.
kind: construction
field: Symplectic geometry
status: conditional
checked: Codex derived a sufficient gradient bound in the uncut region. Global cutoff and topology arguments were not checked.
source: https://arxiv.org/html/2610.17090v1 §9.4.7 on family 340, Proposition 4.2
found: 2026-12-22
---

## Statement

**CITED** idea, **CHECKED** local version. Let $B$ be a smooth Riemannian manifold, $\theta:B\to\mathbb R$ smooth, $v\in S^{N-1}$, $w\in\mathbb R^N$, and
\[
 F(b,v,w)=G_b(w)-R(b)\langle v,w\rangle,\qquad R(b)=\Lambda e^{K\theta(b)},\qquad \Lambda,K>0 .
\]
Assume smoothness on a region containing the critical points considered, defined by $\partial_w F=0$. At each $(b,v)$ either there is at most one such point or $\|d\theta_b\|\ge c>0$ and for every pair of those points
\[
 \|d_bG_b(w)-d_bG_b(w')\|\le L R(b)\|w-w'\|.
\]
If $Kc>L$ the map of these points to $(b,v,d_bF,d_vF)$ is injective. When it is already an immersion from a compact critical manifold it is an embedding.

## Why it works

Equality of sphere covectors means the projections of $w,w'$ to $v^\perp$ agree, so $w-w'=t v$. Equality of base covectors requires the difference on the left of the bound to be $K R(b)t\,d\theta_b$. Thus $Kc|t|\le L|t|$. The only possibility is $t=0$. For example if $G_b$ is quadratic with invertible Hessian near every critical point of $\theta$ and is the same quadratic throughout each such fiber, the equation $\nabla G_b=R v$ gives uniqueness there.

## Limits

The constant $L$ must work for the chosen scale. A cutoff in $w$ can change both the critical equation and the sphere covector. First confine all relevant critical points to the region where the cutoff is one. The argument does not construct the initial family, exclude additional critical points or prove it topologically nontrivial.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED, no direct use seen.** Changing the parameter-dependent scale of the action would change the measure, and branch separation is not an energy lower bound.
- Nearby Lagrangian problem (2026-12-22) — **ARGUED, untested in other dimensions.** Check uniqueness at every critical point of the height function and uniformity of the base derivative estimate before adding the scale.
