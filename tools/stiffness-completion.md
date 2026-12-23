---
name: "Gaussian completion of conditional stiffness"
does: "Convert a free-energy Hessian upper bound into a variance lower bound on one enlarged current."
use_when: "Gluing conditionally independent cells leaves a random contact matrix on the separator."
kind: "comparison"
field: "Statistical mechanics"
status: "proved"
checked: "Scan author derived the general identity by differentiation and total covariance and checked the scaling of the source's square cells."
source: "Goel, https://github.com/david44hello/paper_one_loop_mass_gap_2d_principal_chiral_models/blob/963aec77aed55fe6f1dec7e6d8babb24d2b82cf4/one_loop_mass_gap_2d_principal_chiral_models_v3.pdf §2.2 (3). Status refers only to the identity."
found: 2026-12-23
---

## Statement

Let $F(t)=-\log\int\exp(-F_b(t))d\lambda(b)$ near zero in $\mathbb R^k$ with fixed base measure, finite positive integral and justified differentiation twice. Under the normalized measure at zero put $j=\nabla F_b(0)$, $H_b=F_b''(0)$ with $E|j|^2+E\|H_b\|<\infty$. Assume $H_b\preceq V$ almost surely for a deterministic symmetric matrix. With independent standard normal $g$ define $J=j+(V-H_b)^{1/2}g$. Then $F''(0)=V-\operatorname{Cov}(J)$.

## Why it works

Two derivatives give $EH_b-\operatorname{Cov}(j)$. The new noise adds $V-EH_b$ to the covariance. For $L^2$ cells twisted by $t/L$, sum the cell currents and noises with factor $1/L$ and the conditional Hessians with factor $1/L^2$. A centered unit-variance probe $Q$ yields $u^\top F''u\le u^\top V u-|E[Q u^\top J]|^2$.

## Limits

Include twist-dependent boundary energies exactly once. A pointwise Hessian envelope is needed for the noise. A finite twist needs an integrated bound at intervening twists.

## Tried on

- Yang–Mills mass gap (2026-12-23). Open. Test a gauge-invariant separator probe after integrating links. If the current is invisible by symmetry or the overlap is too small to pay the area term, this trial fails.
