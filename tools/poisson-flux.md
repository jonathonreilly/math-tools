---
name: Flattening a stability test to retain flux variance
does: Turn exclusion of strictly negative positive tests into a sharp area inequality with a variance remainder.
use_when: A drifted stability operator contains a divergence and the negative square of the same shifted one-form.
kind: rigidity
field: Geometric analysis
status: proved
checked: Codex by hand, Poisson solvability, sign and variance normalization
source: https://hexagonmath.org/2612.08139v1 §4 end of the area comparison, before §5
found: 2026-12-26
---

## Statement

PROVED. Let $S$ be a smooth closed connected Riemannian two-sphere of area $A$ and Gauss curvature $K$. Let $\zeta$ be a smooth real one-form and $\Omega$ a smooth Euclidean or complex vector-valued flux density. Suppose for every real smooth $v$,
$$
 e^{-v}\mathcal L(e^v)=K-|\Omega|^2+\operatorname{div}(\zeta-dv)-|\zeta-dv|^2
$$
and no positive smooth test has $\mathcal L\varphi<0$ everywhere. Then for $Q=(4\pi)^{-1}\int_S\Omega\,dA,\ \bar\Omega=4\pi Q/A$,
$$
 16\pi^2 |Q|^2/A+\int_S|\Omega-\bar\Omega|^2\,dA\le4\pi .
$$

## Why it works

CHECKED. Let $m$ be the mean of $K-|\Omega|^2$. Solve $\Delta v=K-|\Omega|^2+\operatorname{div}\zeta-m$ with zero mean, possible since the integral vanishes, using $\Delta=\operatorname{div}\nabla$. The quotient is now $m-|\zeta-dv|^2$. Negative $m$ contradicts the hypothesis. Integrate the definition of $m$, apply Gauss–Bonnet and split the squared norm into squared mean and variance.

PROVED application. The rotation gives charge norm squared $s^2q^2+(1-s^2)M^2$. An upper area bound at the limiting end squeezes the variance to zero. This determines the limiting densities required by the boundary current.

## Limits

The scalar test alone gives no opposite area inequality. The paper excludes the negative test by a first contact and null second variation argument. I did not verify that geometric construction, focusing estimate or classification.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Open as a diagnostic. In a finite compact link space try solving the mean-zero Poisson equation for a signed residual before taking a norm. Reject if the needed derivative estimate uses an inverse gap of the target operator, or if the mean still contains an extensive term. This scalar comparison does not distinguish U(1).
