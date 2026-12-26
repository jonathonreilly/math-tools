---
name: Localizing a radial action by time rescaling
does: Replaces an on-shell integral by endpoint momenta while tracking the effect of a charge-changing boundary term.
use_when: A reduced density is homogeneous under a shift of the lapse exponent and a scaling of an electric potential.
kind: comparison
field: Gauged supergravity
status: proved
checked: Codex · Checked the Euler–Lagrange identity, charge shift and connection variation. No global solution or holographic matching check.
source: https://arxiv.org/abs/2612.39787 §§3.3–3.4 equations (3.17)–(3.21) and §7 equations (7.5)–(7.12)
found: 2026-12-26
---

## Statement

**PROVED.** Let a smooth first-order radial density $L_M$ obey
$L_M(a+\log\lambda,a',\lambda b,\lambda b',\ldots)=\lambda L_M(a,a',b,b',\ldots)$ for $\lambda>0$ with spectators unchanged. Suppose its only undifferentiated $b$ dependence is $-b h'$ for $h$ a function of spectator fields. Put $q_M=\partial_{b'}L_M$, $L_P=L_M+[b(h+h_0)]'$ with $h_0$ constant. Along solutions of the $a,b$ equations and for any continuously differentiable surface term $W$,
\[
 q_P=q_M+h+h_0=\mathrm{constant},\qquad
 \int_{r_1}^{r_2}(L_j+W')\,dr=[\partial_{a'}L_M+bq_j+W]_{r_1}^{r_2},\quad j=M,P .
\]

## Why it works

**CHECKED.** Differentiate at one. The result $L_M=\partial_aL_M+b\partial_bL_M+b'q_M$ is the derivative of $\partial_{a'}L_M+bq_M$ on shell, and $q_M'=-h'$. Adding the surface term shifts the momentum exactly.

The source uses this to keep a global integration constant. On a closed oriented three-manifold with coframe $e$ and connection $A_v=\omega+ve$, curvature $F^I=(v^2-\kappa)\epsilon_{IJK}e^J\wedge e^K/2$ and $\operatorname{tr}T_IT_J=-\delta_{IJ}/2$, vary $\mathcal C=(i/2)\int\operatorname{tr}(A\,dA+2A^3/3)$. Contraction gives $d\mathcal C/dv=-3i(v^2-\kappa)\operatorname{Vol}/2$. The cubic difference leaves $\mathcal C(\omega)$ undetermined.

## Limits

Use fixed gauge and global potentials or include patch terms. The two primitives respond differently to constant shifts of $b$ if $q_M$ varies. An on-shell action identity alone gives no path-integral identity.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, failed as a direct pressure argument.** Check variations off the classical equations. The Wilson integral includes those configurations, and the divergence term would need a measure identity and fluctuation bounds.
