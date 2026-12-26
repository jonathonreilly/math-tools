---
name: Positive diffusion with negative conductivity
does: Separate the susceptibility seen by a charge mode from the isothermal derivative and diagnose a false stability inference.
use_when: The energy and momentum equations close without charge but temperature fluctuates along a pure charge mode.
kind: counterexample
field: Relativistic hydrodynamics
status: conditional
checked: Codex by hand, fixed-energy and fixed-temperature derivatives, sign and neutral limit
source: https://arxiv.org/pdf/2612.40756, §3.7 eq. (3.80), §§4.1–4.2 eqs. (4.10)–(4.15), pp. 18–21
found: 2026-12-26
---

## Statement

ARGUED within the paper's first-order conformal fluid model in three spatial dimensions. Let R,G>0, 0≤Q²<1, M=1−Q² and
$$T=R(2+Q^2)/(2\pi),\quad \mu=2\sqrt3 QR,\quad n=-\sqrt3 QR^3/(16\pi G),\quad
\epsilon=3MR^4/(16\pi G),\quad p=\epsilon/3,\quad s=R^3/(4G).$$
Assume the Landau-frame dissipative charge current is −σT times the transverse gradient of μ/T, with no external field and vanishing linearized divergence of the vortical contribution. Assume the paper's charge diffusivity D=(2−Q²)/(4RM). Then
$$D=\sigma T(\partial_n(\mu/T))_\epsilon,\qquad
\sigma=-R(2+Q^2)^2/(256\pi GM^2)<0.$$
Meanwhile (∂μ/∂n)_s=−32πG/R². Thus decay of this mode is compatible with a failure of thermodynamic convexity.

## Why it works

CHECKED. At fixed energy and zero velocity perturbation, δp=0 so the energy and momentum equations allow a pure charge perturbation. Differentiating MR⁴ at fixed energy gives d log R/dQ=Q/(2M). Using μ/T=4π√3 Q/(2+Q²) yields T(∂_n(μ/T))_ε=−64πGM(2−Q²)/(R²(2+Q²)²). The product gives D, including D=1/(2R) at Q=0. At fixed T instead, d log R/dQ=−2Q/(2+Q²), hence (∂n/∂μ)_T=−R²(2−5Q²)/(32πG(2−Q²)), which vanishes at Q²=2/5.

## Limits

Only the constitutive inference was checked. The gravity solution, gradient expansion and transport input were not rederived. Negative conductivity violates the usual dissipative sign. No stability at finite wave number or at zero enthalpy follows.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Failed as a physical analogue. Wrong-sign matter lacks the positivity needed by the transfer argument. As a diagnostic, verify which variables are fixed before turning a measured response into a spectral claim.
