---
name: Centering an affine cocycle by its range
does: Force a stationary family of bounded affine observables to be constant despite additive translation errors and unbounded variation across the family.
use_when: An average is rigid but individual observables shift by unknown constants and have no common bound.
kind: rigidity
field: CAT(0) geometry and random walks
status: proved
checked: Cocycle cancellation, Lipschitz bound and midpoint equality (Codex, by hand)
source: https://hexagonmath.org/2612.08063v1 §3 Lemma 3.3 and proof of Theorem 1.2 pp. 17–19
found: 2026-12-26
---

## Statement

PROVED for restricted Busemann functions. CHECKED sufficient form. Let a group act isometrically on a separable geodesic space $V$. Suppose every continuous bounded convex $F$ with $F(x)=\sum_h\mu(h)F(hx)$ is constant, for a finitely supported probability $\mu$. Let $\lambda$ on a parameter space be stationary for $w\mapsto h^{-1}w$ with those weights. Suppose $b_w$ are measurable in $w$, affine along geodesics, 1-Lipschitz, individually bounded on $V$, and $b_w(hx)=b_{h^{-1}w}(x)+c(w,h)$. Then almost every $b_w$ is constant on $V$. With continuous dependence at each point, this holds on the support.

## Why it works

Put $R_w=\sup b_w-\inf b_w$, $m_w=(\sup b_w+\inf b_w)/2$, measurable using a countable dense set. Centering at $m_w$ cancels the cocycle exactly and $R$ is unchanged by the action. Thus
$$F(x)=\int\frac{(b_w(x)-m_w)^2}{1+R_w^2}\,d\lambda(w)$$
is harmonic, convex, bounded by $1/4$ and $1/2$-Lipschitz since $R/(1+R^2)\le1/2$. Constancy makes the integrated midpoint deficit $\int (b_w(x)-b_w(y))^2/(4+4R_w^2)\,d\lambda$ zero. Take a countable intersection and use continuity.

## Limits

The paper obtains the Liouville property on a minimal closed convex invariant carrier in a proper CAT(0) space with finite geometric Tits boundary dimension, no boundary fixed point and symmetric finite generating law. Decreasing near-minimal sublevels produce an invariant boundary center if the minimum escapes. I did not verify all the boundary center inputs, the splitting or the product reduction.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use seen. A qualitative constancy theorem does not bound a sequence of almost invariant modes. The bounded affine family and its harmonic rigidity would both need substitutes.
