---
name: Bounding a singular orbit integral by the largest Gram minor
does: Replace proximity to a common invariant line by one radial power and only a logarithm of a Gram discriminant.
use_when: A quotient density is an integral of the reciprocal of the largest infinitesimal projective velocity.
kind: bound
field: Invariant theory and harmonic analysis
status: proved
checked: CHECKED here, real split normalization and the two chart integrals
source: https://arxiv.org/pdf/2612.36478 §§5.3–5.5, Lemmas 5.6 and 5.10, pp. 29 and 33–35
found: 2026-12-27
---

## Statement

PROVED, real split case. For $g\ge2$ real traceless matrices $X_i=\left(\begin{smallmatrix}a_i&b_i\\c_i&-a_i\end{smallmatrix}\right)$ let $q_{ij}=\operatorname{tr}(X_iX_j)/2$, $R=\max|q_{ij}|$, $\Delta$ the largest absolute two-row two-column minor of $q$. Assume $\Delta>0$, and, for this version, $X_1$ diagonalizable over $\mathbb R$ with $q_{11}=R$. Then
$$\int_{\mathbb R}\frac{du}{\max_i|c_i-2a_i u-b_i u^2|}\le C_g R^{-1/2}(1+\log^+(R^2/\Delta)).$$
Here $\log^+ t=\max(\log t,0)$. Vanishing of all minors is equivalent to simultaneous triangularizability over the algebraic closure.

## Why it works

CHECKED. The quadratic is velocity on the projective line. A change of basis multiplies each velocity by the same Möbius derivative as the integration variable. Rescale to $R=1$ and diagonalize $X_1$ to $(1,-1)$. Then $|a_i|\le1$ and $S_{ij}=q_{ij}-a_ia_j=(b_ic_j+b_jc_i)/2$. Each $S$ is a minor and expanding the other minors gives $\max|S|\asymp\Delta$. The numbers $b_ic_j,b_jc_i$ have sum $2S_{ij}$ and product $S_{ii}S_{jj}$, so $\max|b|\max|c|\asymp\Delta$. Balance both maxima to their geometric mean by diagonal conjugation. On $|u|\le1$ the first velocity controls $|u|$ and the others then control $\max |c|$. Integrate $1/\max(|u|,\sqrt\Delta)$ there. Invert $u$ to interchange the two off-diagonal entries outside. Restore the scale.

PROVED algebra. A two-plane of Gram rank at most one is perpendicular to an isotropic line in the three-dimensional trace pairing. Its generator is nilpotent and its perpendicular preserves the generator's kernel. A one-dimensional family triangularizes directly. Conversely upper triangular traceless matrices have Gram rank at most one.

## Limits

The displayed split calculation does not assert such a diagonalization for compact real forms. I did not audit the nonsplit cases. A loss in $R$ remains even if the relative minor is large.

## Tried on

- Yang–Mills (2026-12-27) — CHECKED analog below in coverage. Use several Wilson loops to control a near-common axis. The compact form needs a sphere argument. ARGUED, open whether any relevant transfer remainder can be bounded by that loss.
