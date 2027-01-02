---
name: Separating shell transfer from compressive production
does: Split the variance balance of a compressible density into conservative shell exchanges and a signed source.
use_when: An observed spectrum is being read as a cascade although the transported quadratic quantity is not conserved.
kind: comparison
field: Compressible magnetohydrodynamics
status: proved
checked: Codex derived the skew-adjoint operator and source signs independently, without rerunning simulations
source: https://arxiv.org/pdf/2612.35610v1 Main equations (1)–(7) and End Matter equations (17)–(26), PDF pp. 2–3 and 9–10
found: 2026-12-26
---

## Statement

PROVED. For smooth real periodic fields satisfying $\partial_t\rho=-\nabla\cdot(\rho u)$, write $\rho=\rho_0+f$ with constant spatial mean $\rho_0$ and $f=\sum_{Q>0} f_Q$ in disjoint real orthogonal Fourier shells. For $P_K=\|f_K\|_2^2/2$ define
\[
 A(Q,K)=-\int f_K\,(u\cdot\nabla f_Q+\tfrac12 f_Q\nabla\cdot u),\qquad
 S(K)=-\int f_K(\rho_0+\tfrac12 f)\nabla\cdot u .
\]
Then $A(Q,K)=-A(K,Q)$, $\dot P_K=\sum_Q A(Q,K)+S(K)$ and
$\dot P_{>k}=\sum_{Q\le k<K}A(Q,K)+\sum_{K>k}S(K)$, with positive donor indices. An extra right-hand side $D$ adds $\langle f_K,D\rangle$ for each nonzero shell.

## Why it works

CHECKED. The adjoint of $u\cdot\nabla$ is $-u\cdot\nabla-\nabla\cdot u$ where the final term is multiplication. Subtracting its symmetric part forces the factor one half. The compressive term on the mean has no partner among positive shells. Internal exchanges now cancel above any cutoff. As a check, summing every shell gives $-\tfrac12\int \rho^2\nabla\cdot u$.

ARGUED and tested. In steady state away from appreciable local dissipation, the derivative of forward flux $\Pi$ is the shell source density. With $\Pi_s$ the solenoidal part, $r=(\Pi-\Pi_s)/\Pi_s$ and a model $P(k)\propto|\Pi_s|\tau(k)/k$, the local log slope is approximately $d\log\tau/d\log k-1+k S(k)/\Pi-d\log|1+r|/d\log k$.

## Limits

The flux model requires nonvanishing relevant fluxes and is not implied by the balance. Boundary flux, aliasing and discretization errors may mimic sources. I did not verify the data or slope fits.

## Tried on

- Compressible turbulence (2026-12-26) · ARGUED. Test anomalous dissipation claims by estimating the source above and below the proposed scaling range before assuming a constant flux.
- Yang–Mills (2026-12-26) · ARGUED. Untested as an accounting check for proposed scale flows. Take the adjoint in the actual weighted measure. Any symmetric source left at each step must be controlled in the signed volume difference. The identity itself has no group discrimination.
