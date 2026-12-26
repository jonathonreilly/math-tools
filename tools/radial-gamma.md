---
name: Gamma domination with an affine determinant weight
does: Control log-determinant loss on a bounded positive matrix slice without estimating its normalizer.
use_when: A Gibbs weight contains a positive determinant power and a second affine determinant from constraints.
kind: concentration
field: Hamiltonian dynamics and convex geometry
status: proved
checked: CHECKED by Codex by factoring the radial likelihood ratio and testing the unweighted segment
source: https://hexagonmath.org/2612.08356v1 · §8, proof of the first dimension threshold, with the centre in §3
found: 2026-12-26
---

## Statement

PROVED. Let B be a bounded affine section of real symmetric positive definite matrices of affine dimension $d\ge1$ with nonempty relative interior, and let C be an affine map to positive definite matrices of order m on B (allow empty determinant 1). Under relative Lebesgue density proportional to $(\det X)^\kappa\det C(X)$, $\kappa>0$, take the unique determinant maximizer A. Then $\kappa D$, $D=\log(\det A/\det X)$, is stochastically dominated by a rate-one gamma variable of shape $d+m$. In particular $E D\le(d+m)/\kappa$.

## Why it works

CHECKED. Each ray $X=A+rH$ reaches a singular boundary. Strict convexity gives increasing D from zero to infinity, with concave inverse $r(t)$. Divide the polar density in $t=D$ by $e^{-\kappa t}t^{d+m-1}$. The quotient is
$$(r/t)^{d+m-1}r'(t)\det(C(A+rH)/r).$$
Every factor decreases. The matrix in the determinant is $C(A)/r+C_{\rm lin}(H)$ and stays positive. Integrate directions, normalize and use the one-crossing property. On $X=\mathrm{diag}(1+x,1-x)$, $|x|<1$, the unweighted ratio is proportional to $e^{-t}/\sqrt{1-e^{-t}}$, also decreasing.

## Limits

An inverse determinant, a curved constraint, or hidden Jacobian can reverse the comparison. Concentration in this bound needs a small dimension-to-power ratio. The source's matching necessity uses additional structure. I did not check its total variation rate.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Failed for a growing Gram description of SU(2) links as unit quaternions. More than four vectors force determinant zero. A local positive-definite section would still need a positive exponent and control of accumulated normalization errors.
