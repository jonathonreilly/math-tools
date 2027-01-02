---
name: Essential norm from a cotangent branch sum
does: Compute the exact Sobolev essential norm of every iterate of a smooth covering transfer operator.
use_when: A few contracting branches ruin a worst-branch test while their inverse Jacobian weight is small.
kind: decay-and-gaps
field: Smooth dynamics and microlocal analysis
status: proved
checked: CHECKED by hand the surviving Jacobian and an independent Fourier-mode calculation.
source: https://arxiv.org/pdf/2612.36689v1 Appendix B pp. 32–34 Theorem B.1 and Corollary B.2
found: 2026-12-29
---

## Statement

PROVED. Let $f$ be a smooth local diffeomorphism of a connected closed Riemannian manifold, $s>0$, $P u(x)=\sum_{f(y)=x}u(y)/J_f(y)$ with absolute volume Jacobian. Use $\|u\|_{H^s}=\|(1+\Delta)^{s/2}u\|_2$, $\Delta\ge0$. For $F=f^n$, $n\ge1$,
$$\|P^n\|_{\rm ess}^2=B_n=\max_{x,|\eta|=1}\sum_{F(y)=x}\frac{|DF_y^*\eta|^{-2s}}{J_F(y)}.$$
Essential means distance to compact operators. Thus $r_{\rm ess}=\inf_n B_n^{1/(2n)}$. A strict test $B_n<1$ persists for smooth maps sufficiently close in $C^1$.

## Why it works

PROVED. With $\Lambda=(1+\Delta)^{1/2}$ put $T=\Lambda^s P^n\Lambda^{-s}$. In $TT^*$ the inner kernel is that of $\Lambda^{-2s}$ pulled back along pairs of inverse sheets. Distinct sheets give smooth kernels. On one sheet the Fourier change of variables $\zeta=DF_y^*\eta$ cancels one of two inverse Jacobians. The two outside factors restore order zero. CITED the essential norm of an order-zero classical pseudodifferential operator is the sup norm of its principal symbol. Apply the C*-identity modulo compact operators.

## Limits

CHECKED. For $x\mapsto mx$ on a circle, $m\ge2$, only frequencies divisible by $m^n$ survive. Their norm ratios tend to $m^{-ns}$, agreeing with the formula. The calculus theorem and global mixing proof were not rederived. Even zero essential radius allows isolated slow modes of arbitrary multiplicity.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED failed as a direct gap test. A smooth kernel at fixed finite volume can already be compact. A rank-two spectrum $1,1-\varepsilon$ has zero essential radius for every $\varepsilon$. The trace still sees the second mode.
