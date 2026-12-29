---
name: Lifting a gap through a tilted gauge orbit
does: Recovers a Poincaré bound for all functions from an invariant one after an extensive symmetry-breaking tilt.
use_when: A conditional layer has small local fields and the invariant estimate is accessible only after orbit averaging.
kind: decay-and-gaps
field: Gauge theory and conditional variance
status: proved
checked: CHECKED by Codex by hand for disintegration, the directional covariance norm and the rectangle constants. Existence of a uniform base gap is a separate input.
source: https://doi.org/10.5281/zenodo.25644014 §6.1 Proposition 6.1 pp. 24–25, assembly in §6.2 Proposition 6.2 pp. 25–26
found: 2026-12-28
---

## Statement

**PROVED.** On a free SU(2) lattice rectangle let $\mu$ be the Wilson law with density proportional to $\exp(2b\sum_p\mathrm{Tr}U_p)$, $b\ge0$, against product Haar. Use the metric with $i\sigma_a/2$ orthonormal and $\mathcal E_\xi(f)=\frac12 E_\xi\sum_e|\nabla_e f|^2$. Write $gU$ for site gauge action, $T=\sum_e\mathrm{Tr}(U_e M_e)$ with $M_e=t_e h_e$, $0\le t_e\le\epsilon$, $h_e\in SU(2)$. Let $\nu\propto e^T\mu$ and $\tilde\nu\propto(\int e^{T(gU)}dg)\mu$, integrating independent Haar site gauges. Suppose $\gamma=(3/8)e^{-16\epsilon}-\epsilon>0$ and every smooth invariant $\Phi$ has $c\,\mathrm{Var}_{\tilde\nu}\Phi\le\mathcal E_{\tilde\nu}(\Phi)$, $c>0$. Then every smooth $f$ satisfies
$$\mathrm{Var}_\nu f\le\left[\frac8\gamma+\frac1c\left(2+\frac{8\epsilon^2}{\gamma^2}\right)\right]\mathcal E_\nu(f).$$
Conversely the full gap implies the invariant bound at the same constant.

## Why it works

**PROVED.** Given $U$ distributed as $\tilde\nu$, sample $g$ with density proportional to $e^{T(gU)}$ on gauges. Then $gU$ has law $\nu$. The conditional one-site gap is at least $(3/8)e^{-16\epsilon}$ by oscillation, and the off-diagonal mixed Hessian row sum is at most $4\epsilon/2$. Lemma 3.1 subtracts half this row sum. Thus the expected orbit variance is at most $(8/\gamma)\mathcal E_\nu(f)$ since a gauge moves at most four edges and each edge has two ends.

**CHECKED.** The conditional mean $\bar f(U)$ is invariant. A derivative consists of the rotated derivative plus a covariance with the derivative of $T(gU)$. Test all link derivatives at once against $\sum_e|\lambda_e|^2=1$. For the directional score $\Psi$, $|\nabla_{g_x}\Psi|\le(\epsilon/2)\sum_{e\ni x}|\lambda_e|$. Its squared gradients sum to at most $2\epsilon^2$, so the orbit variance of the score is at most $\epsilon^2/\gamma$. Cauchy and duality give
$$\mathcal E_{\tilde\nu}(\bar f)\le2\mathcal E_\nu(f)+(\epsilon^2/\gamma)\,E[\mathrm{Var}(f(gU)\mid U)].$$
Combine with total variance. This single dual test removes a factor of the number of links.

## Limits

**CHECKED.** No small bound on the total oscillation of $T$ is assumed. The orbit gap, the mixed derivative estimate and the invariant gap are separate obligations. At $\epsilon\le1/100$, $c\le3/8$ one obtains at least $c/12$. In a stack, each weak plaquette must put its four links in different conditional blocks to leave linear link tilts.

## Tried on

- Yang–Mills (2026-12-28). **ARGUED, open as a subsidiary step.** On a coarse conditional layer test the orbit Hessian first. Four aligned large staples violate the small-field premise even if typical staples cancel. The estimate would be for the sampler and does not imply a Hamiltonian gap.
