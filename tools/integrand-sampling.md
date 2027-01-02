---
name: Empirical integration with movable branch points
does: Approximate a parameterized integral from selected integrand samples and a few reference integrals.
use_when: The integral has a threshold but a deformed integrand has cheap, parameter-dependent singular factors.
kind: computation-to-proof
field: Multiloop amplitudes
status: tested-only
checked: Codex checked the branch-point expansion, weight normalization and discrete error inequality. No numerical accuracy replay.
source: https://arxiv.org/pdf/2612.35636v1 pp. 1–3 (1)–(12), Appendices A–B p. 7
found: 2026-12-26
---

## Statement

ARGUED numerical method. Fix a common integration domain, with any deformation Jacobian inside $f(x;s)$. For quadrature nodes and nonzero weights $(x_i,\omega_i)$ form $Y_{ik}=\sqrt{|\omega_i|}f(x_i;s_k)$. Normalize nonzero columns by their norms $\rho_k$. Pick $r$ reference columns by pivoted QR and $n\ge r$ rows by pivoting the adjoint of leading left singular vectors. Let $A$ be the selected normalized block of full column rank. For reference integrals $I_j$ set
$$\widehat I(s)=\sum_{j,a} I_j \rho_j^{-1}(A^+)_{ja}\sqrt{|\omega_a|}\,f(x_a;s).$$
PROVED conditional bound (B2). If the full grid reconstruction $g'$ of $g_i=f(x_i;s)$ has relative error $\delta$ in $\|g\|^2=\sum|\omega_i||g_i|^2$, the relative grid sum error is at most $\delta\sqrt{\sum|\omega_i|}\|g\|/|\sum\omega_i g_i|$ for nonzero denominator.

## Why it works

CHECKED. The pseudoinverse reproduces each normalized reference column, and Cauchy–Schwarz in absolute weights gives the bound. For the unit-mass bubble use $f=-z'\log(1-sz(1-z))$, $z=x+i\lambda x(1-x)(1-2x)$, $\lambda>0$. With $u=x-1/2$, $z-1/2=(1-i\lambda/2)u+2i\lambda u^3$. Hence the sampled branch points are $4+16(1-i\lambda/2)^2u^2+O(u^4)$. Nearby nodes approach the physical pinch quadratically from below. Avoid sampling the pinch itself. For strong cancellations, sample already summed subregions.

## Limits

ARGUED. Selected-row accuracy cannot certify the full residual. Include quadrature and reference errors separately and check for crossed poles. No fixed finite off-axis sample sum has the exact real cusp. The paper tests rank and accuracy empirically.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, failed as a direct certificate. Separate relative errors on two exponentially large partition functions need certified absolute log accuracy. Test whether shared subregion residuals cancel in the defect uniformly under doubling. The grid bound gives no such guarantee.
