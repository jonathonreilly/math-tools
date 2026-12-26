---
name: Lindeberg replacement through a quadratic feature
does: Closes an order-four comparison for a growing linear observable by transferring its bounded tensor square first.
use_when: The laws match through order three and the fourth derivatives have small mean square sensitivity but large maxima.
kind: comparison
field: Universality of spin dynamics
status: proved
checked: Codex checked the endpoint multiplier, energy counting, fourth-power estimate and independent completion by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Functional-universality-of-critical-SK-autocorrelations-October-5-2026/critical-sk-autocorrelations.pdf §8, (44)–(46), averaged sensitivities and replacement
found: 2026-12-22
---

## Statement

**PROVED.** For $n$ Ising spins with probability proportional to $\exp(\sum_{i<j}J_{ij}X_iX_j/\sqrt n)$ take independent entries of law $(1-t)N(0,1)+t(\delta_{-1}+\delta_1)/2$, $0\le t\le1$. Write $H=\sum_i(I-P_i)$ for conditional heat-bath projections $P_i$, $T=n^{2/3}$ and $B_k(z)=\langle S_k,(z+TH)^{-1}S_k\rangle$ in Gibbs $L^2$, summing coordinates, for $S_1=X/n^{1/3}$, $S_2=XX^T/n$. For fixed $z>0$, $\sup_t E_t B_2(z)\to0$. For every finite list of positive $z$ the sign and Gaussian $B_1$ vectors have the same finite limiting law.

## Why it works

**CHECKED.** Vary one bond $e$ by $\theta$ in the exponent, $u=\tanh\theta$. Use unnormalized weight $1+uX_iX_j$. Only the two endpoints have nonlinear energy multipliers, $(1-u^2)/(1+usm)$ for the other sign $s$ and old conditional mean $m$. Write $M(u)$ for the corresponding mass-plus-energy form, $b(u)$ for the source functional, $Y=M(0)^{-1}b(0)$, $B=B_k$. Set
\[
 R_e=\frac{\|b'(0)-M'(0)Y\|_{M(0)^*}}{\sqrt{1+B}},\qquad
 \Gamma_e=\frac{T\sum_{i\in e}\|(I-P_i)Y\|_2^2}{1+B}.
\]
Testing the old equation with $X_iX_j$ times a test cancels all but endpoint terms, giving $R_e^2\le2T\Gamma_e/z$. The pair average of $\Gamma_e$ is at most $2/n$. For $S_2$ the pointwise residual is bounded. For $S_1$ use Cauchy–Schwarz on the stationary resolvent integral. The squared overlap is exactly the inner product of two $S_2$ values, giving $R_e^2\le C_z(1+n^{1/3}\sqrt{B_2})$. Multiply by the averaged bound to pay for fourth powers.

**PROVED** in §§7–8. Compactify by $1/(1+B)$. Expand at the old optimizer so the residual enters quadratically. Taylor-expand each raw entry at zero through order three, but bound derivatives using a fresh independent mixture entry as the base. This preserves the complete iid law for pair averages. Four derivatives cost $n^{-2}$, canceled by the pair count. The remaining errors vanish first for $B_2$, then for $B_1$ by the displayed estimate.

## Limits

Requires the Gaussian vanishing result, control of static overlaps even with polynomial reweighting, and derivative bounds throughout the Taylor segment. I did not verify all of the static estimates. Endpoint equality alone would miss the required supremum over mixtures.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22) · no direct use.** Comparing Wilson and another plaquette weight would require a small summed remainder for the full pressure difference. A per-plaquette fourth-order error times the fine volume fails. Independent sign disorder is absent.
- **ARGUED · Critical dynamic universality (2026-12-22) · untested.** For nonsymmetric disorder first examine the third derivative. A nonzero third cumulant defeats this fourth-order budget.
