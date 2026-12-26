---
name: Translated lines for cancellation in ReLU sums
does: Turns local ridge-transform derivative bounds into a correlation bound on the entire network.
use_when: Coefficients can be arbitrarily large and nearly coincident breaks defeat individual bounds.
kind: bound
field: Approximation theory
status: proved
checked: CHECKED by Codex for the cancellation of both inverse powers of the crossing gap
source: https://arxiv.org/pdf/2612.41251#page=13 (Appendix A, Lemma A.1, pp. 13–15)
found: 2026-12-26
---

## Statement

**PROVED.** Let $\mu,\omega$ be probabilities on $\mathbb R^d$, $\nu$ a finite signed measure annihilating affine functions. Let $\omega,\nu$ be supported in the Euclidean ball of radius $B\ge2$. Write $\bar x=(x,1)$, $p=(u,t)$, $H(p)=\int(p\cdot\bar x)_+d\nu$. Assume $H$ is $C^2$ for $u\ne0$. Fix $0<h<1/10$, $0<\ell\le h/(10(B+2))$. Each translate of $\omega$ by a vector of length $\le100h$ must be dominated by $K\mu$. For all $p,q$ with unit spatial parts, $|t_p|\le B$, $\|p-q\|\le\ell$, require
$$|H(q)|+\|\nabla H(q)\|+\|\nabla^2H(q)\|_{\rm op}\le E\sqrt{\omega\{|p\cdot\bar x|\le h\}}.$$
Use ambient derivatives. For any affine function plus at most $s$ arbitrary scalar multiples of ReLUs of affine forms, denoted by $g$,
$$|\int g\,d\nu|\le C(10+d+s+B+h^{-1}+\ell^{-1})^C\sqrt K\,E\|g\|_{L^2(\mu)}$$
with absolute $C$.

## Why it works

Localize the even homogeneous transform around the active parameters with smooth cutoffs. Normalize each crossing normal $q_j$ to have spatial dot product one with a transverse direction. Perturb the base point so the crossing gaps dominate pairwise parameter distances up to polynomial factors. Translate the line slightly in each coordinate, preserving crossing order. The translated values recover the transverse part of each affine piece. Summation by parts pairs the affine coefficients with differences of gradients of the localized transform.

**CHECKED.** On a gap $b$, the slope costs $b^{-3/2}$ in line $L^2$, from integrating a centred linear function. Transverse recovery costs $b^{-1/2}$. A gradient difference gains $O(b)$, and its dot product with $q_j$ gains $O(b^2)$ by Euler homogeneity and Taylor's theorem. Both products are $O(\sqrt b)$ up to the polynomial and local norm factors. The slab probability cancels the cost of choosing the lines.

## Limits

The polynomial exponent is unspecified. Discrete reference laws generally fail translation domination. I did not independently check the parity-specific transform estimates or every localization constant.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. There is no representation by a controlled number of affine pieces with the stated domination under shifts.
