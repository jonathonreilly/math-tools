---
name: Product approximation for an almost diagonal cubic phase
does: Estimate a Gaussian oscillatory integral by its variance even when the variance grows.
use_when: Whitening makes a cubic tensor nearly diagonal and each coordinate is individually weak.
kind: comparison
field: Asymptotic enumeration
status: proved
checked: CHECKED by Codex via Hermite orthogonality and scalar fourth moments.
source: https://doi.org/10.5281/zenodo.25650707 §4.4, Lemmas 4.8–4.9, p. 15
found: 2026-12-26
---

## Statement

**PROVED** in the graph calculation. **CHECKED** general form. Take $g_a$ independent standard real Gaussians, $1\le a\le n$, $F$ a real symmetric three-tensor (ordered indices), $\Psi=\sum F_{abc}g_ag_bg_c$. Define
$$
\alpha_a=F_{aaa},\qquad \beta_a=3\sum_{b\ne a} F_{abb},\qquad
R^2=6\sum_{\text{not all equal}} F_{abc}^2 .
$$
If $|\alpha_a|,|\beta_a|\le t_a$ then
$$
|\mathbb E e^{i\Psi}-e^{-\mathbb E\Psi^2/2}|
\le R+R^2/2+680\sum_a t_a^4.
$$

## Why it works

**CHECKED.** The one-coordinate projection is $\phi_a(g_a)=\alpha_a g_a^3+\beta_a g_a$. The residual consists of $3F_{abb}g_a(g_b^2-1)$ for $a\ne b$ and $6F_{abc}g_ag_bg_c$ for $a<b<c$. Their squared norms sum to $R^2$. Removing the residual from the phase costs $R$ by Lipschitz continuity, and restoring its variance costs $R^2/2$. For each independent factor compare the cosine and exponential through their common quadratic term. Since $\mathbb E(|g|^3+|g|)^2=22$ and $\mathbb E(|g|^3+|g|)^4=14868$, the remainder constant is $14868/24+22^2/8=680$. Telescope factors of modulus at most one.

## Limits

This is absolute error. For relative accuracy compare it to the possibly tiny main exponential. The paper first separates the constant graph mode in $(I+A/s)^{-1/2}$ for adjacency $A$ of an $s$-regular host. I did not verify all its tensor norm estimates.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, failed as a direct cubic estimate in a colour-preserving Gaussian basis. A cubic built from the alternating structure tensor has no same-colour diagonal. Compute $R^2$ before using any cancellation between volumes. A real Euclidean weight would also need a replacement for the unit-modulus bound.
