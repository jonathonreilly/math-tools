---
name: Logarithmic cutoff for a degenerate ground-state quotient
does: Show asymptotic collinearity from a weighted gradient estimate without a uniform positive lower bound on the reference.
use_when: Ratios are bounded but their energy is multiplied by a density that may approach zero.
kind: rigidity
field: Constructive field theory
status: proved
checked: CHECKED the two-limit variance estimate and uniform integrability step (assistant)
source: https://mathpreprints.org/SXPCR.CKWKG/v1.pdf §2.5, proof of Theorem 2.1 steps 2–4, pp. 8–9
found: 2026-12-26
---

## Statement

PROVED in the particle argument. CHECKED sufficient formulation. On probability spaces with gradient $D$ satisfying the Lipschitz chain and product rules and a common Poincaré inequality $\mathrm{Var}(f)\le P E|Df|^2$, let $\rho_j>0$, $g_j=\rho_j k_j$ be real Sobolev data, $|k_j|\le B$, and put $l_j=\log\rho_j$. Assume
$$\sup_j E(l_j^2+|Dl_j|^2)\le C,\qquad
\delta_j=E[\rho_j^2|Dk_j|^2]\to0,$$
and uniform integrability of $\rho_j^2$. Then $\mathrm{Var}(k_j)\to0$ and $E|g_j-(E k_j)\rho_j|^2\to0$. A subsequence has a common limiting scalar in this conclusion.

## Why it works

CHECKED. Cut off $k_j$ by $\chi(l_j)$, linear from zero at $-2n$ to one at $-n$, constant elsewhere. Its energy is at most $2e^{4n}\delta_j+2B^2C/n^2$, while the squared error is at most $B^2 C/n^2$. Apply Poincaré, send $j$ to infinity first and then $n$ to infinity. Truncate $\rho_j^2$ at a fixed large level to return to the weighted norm. In the paper a quadratic-form subtraction for approximate eigenvectors supplies $\delta_j$.

## Limits

Bounded second moments of $\rho_j$ alone do not give uniform integrability of its square. I did not verify the field-specific estimates of the potential, passage to rest fibers or the zero-field current bounds.

## Tried on

- Yang–Mills mass gap (2026-12-26) · ARGUED · Failed as an initial gap argument when the common Poincaré constant is itself the target. A possible later use is multiplicity of a glueball already shown to be isolated. First look for a positive reference with a cutoff-uniform log-gradient bound. Untested there.
