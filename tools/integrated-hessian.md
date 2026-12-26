---
name: Directional variance under an integrated convex tilt
does: Bounds a time-averaged score by one directional curvature integral using the same Hessian in the density and derivative.
use_when: Conditioning cancels a terminal partition function and leaves a Gaussian tilted by a negative convex integral.
kind: concentration
field: Spin glasses and random matrices
status: proved
checked: CHECKED by Codex for the finite-dimensional Hessian inequality and the sign test for Gaussian star fields
source: https://arxiv.org/pdf/2612.41302#page=37 (§6.3, Lemmas 6.7–6.8, (6.24) and (6.28)–(6.30), pp. 37–39)
found: 2026-12-26
---

## Statement

**PROVED (finite-dimensional specialization).** Let $z$ have density proportional to $\exp(-|z|^2/2+\ell(z)-V(z))$ on $\mathbb R^d$ for affine $\ell$ and $V=\int_0^1\Phi_r(L_r z+a_r)\,dr$. Take bounded measurable matrices and offsets, convex $C^2$ functions with jointly measurable derivatives and uniformly bounded values at zero, gradients and Hessians. For an interval $I$ of length $\delta>0$ and fixed vector $v$ in the target space, set $U=\delta^{-1}\int_I v^\top\nabla\Phi_r(L_r z+a_r)\,dr$. Then
$$\operatorname{Var}U\le\delta^{-2}\mathbb E\int_I v^\top J_r v\,dr,\qquad J_r=D^2\Phi_r(L_r z+a_r).$$

## Why it works

**CHECKED.** Put $K=I_d+\int L_r^\top J_r L_r dr$. Matrix Cauchy–Schwarz followed by time Cauchy–Schwarz gives $|DU[h]|^2\le(\delta^{-2}\int_I v^\top J_r v)\,h^\top Kh$. Optimize in $h$, then apply **CITED** Brascamp–Lieb with inverse curvature $K^{-1}$. In the source Itô's formula on $r\Phi$ and a change of drift give a positive terminal $\Phi$ in the log density. Conditioning on the terminal spin cancels it against the Gibbs normalizer and leaves the negative integral.

## Limits

An opposite sign in the density destroys the comparison. Conditioning costs a variance of conditional means unless symmetry or another estimate removes it. I did not verify the Gaussian path-space extension or the cited PDE theory.

## Tried on

- Yang–Mills (2026-12-26) · CHECKED obstruction to a direct application, open after changing conditioning. In LIBRARY star-score.md the marginal contains a positive log partition function. At zero field each unit path is Haar in four real coordinates, with variance $1/4$ per component. Distinct path monomials with an unpaired link have zero covariance, hence the two paths give diagonal curvature $1-\beta/2$ in the negative log density. This fails at $\beta\ge2$. Try conditioning a normalized interpolation on an endpoint, then reject if the leftover potential still has the wrong sign or its conditional means fluctuate without control.
