---
name: Paying for Gaussian threshold violations with variance slack
does: Separates many simultaneous defects from an arbitrary pinned core by inflating one marginal covariance.
use_when: Bad labels are correlated and a local cluster estimate tolerates a little extra variance.
kind: bound
field: Constructive field theory
status: proved
checked: CHECKED by Codex — marginal precision, pins, exponent constants and a conditional Gaussian variant with cost per defect
source: https://github.com/marikgoldstein/qed3-mass-gap/blob/ae798153b56caf21b5efdfac843fa8aeece07744/paper/mass_gap_abelian_higgs_3d.pdf Lemma 10.1 p. 42 and §9.6
found: 2026-12-26
---

## Statement

PROVED. Take disjoint finite coordinate sets $B,U$, pins $H\subset B$, a positive definite covariance $C$ on $B\cup U$ with $C\le\mu^{-1}I$, $\mu>0$, $P\ge0$, $0<\eta\le1/2$, $1\le\lambda\le1+\eta$. Write $I_D^H$ for integration against the normalized centered Gaussian **density** of covariance $D$ evaluated at $x_H=0$ and integrated in the other coordinates. For any nonnegative measurable $F(x_{B\setminus H})$,
$$I_{\lambda C}^H[F\prod_{u\in U}1_{\{|x_u|>P\}}]\le
(1+2\eta)^{(|B|+|U|)/2} e^{-\mu\eta P^2|U|/6}
I_{(1+2\eta)C_{BB}}^H[F].$$

## Why it works

CHECKED. With $Q=C^{-1}$, bound all the indicators together by $\exp(\mu\eta(\|x\|^2-P^2|U|)/6)$. The gap $1/\lambda-1/(1+2\eta)$ is at least $\eta/3$. Comparing normalized densities costs exactly $((1+2\eta)/\lambda)^{(|B|+|U|)/2}$ before relaxing. Integrating out $U$ at fixed $B$ gives the stated marginal even on the pinned plane.

**CHECKED refinement, derived here.** One can avoid the determinant price on $B$ if the next estimate accepts a low-rank covariance change. Assume only $C_{UU}\le\mu^{-1} I$, with $C$ still positive definite. For $\sigma>\lambda>0$, put
$$ D=\lambda C_{BB}+(\sigma-\lambda)C_{BU}C_{UU}^{-1}C_{UB},\qquad
A=\left(\frac{\sigma}{\lambda}\right)^{|U|/2}
\exp\left[-\frac{\mu P^2|U|}{2}\left(\frac1\lambda-\frac1\sigma\right)\right]. $$
Then the left side is bounded by $A I_D^H[F]$. For $U$ empty take the update to be zero. Compare only the marginal density of $x_U$ at $\lambda$ and $\sigma$ on the threshold event. Their ratio is at most $A$. Keep the conditional law of $x_B$ given $x_U$ fixed. Its mean is $C_{BU}C_{UU}^{-1}x_U$ and its covariance is $\lambda(C_{BB}-C_{BU}C_{UU}^{-1}C_{UB})$. Integrating in the new $x_U$ gives exactly $D$, including the density on the pinned plane. As a separate check, represent $x_B$ as that linear mean plus independent noise. Increasing the first term's input variance from $\lambda$ to $\sigma$ adds just the displayed positive matrix, of rank at most $|U|$. The Schur complement gives $D\le\sigma C_{BB}$.

CHECKED alternative. If the downstream estimate can instead accommodate a moment $p>1$, an upper bound using the original covariance is
$$
(I_{\lambda C_{BB}}^H[F^p])^{1/p}
\big(A I_{\lambda C_{BB}}^H[1]\big)^{1-1/p}.
$$
Apply Hölder under the pinned measure. Conditional on zero pins, $x_U$ is still centered and its covariance is at most $\lambda C_{UU}$. Comparing that conditional Gaussian to its dilation by $\sigma/\lambda$ bounds the event probability by $A$.

## Limits

The integral is unnormalized after pinning. A conditional expectation would introduce extra density ratios. No independence is needed. The core factor can erase the gain. Matrix order does not order expectations of arbitrary nonnegative functions. Even for independent $B,U$ with no pins, taking $F$ supported on a shrinking ball around zero gives a ratio of core integrals tending to $(\sigma/\lambda)^{|B|/2}$ under the two scalar dilations. Thus the refinement cannot simply be followed by swapping in the uniformly inflated covariance. The library's observation-rank estimate is related but does not carry an arbitrary pinned integrand through this step. I did not verify the full model's accounting for that cost.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Open, worth trying on high modes after fixing coarse averages. Require $\mu\eta P^2/6$ to beat the per-defect entropy plus $(1+|B|/|U|)\log(1+2\eta)/2$. Test a single defect and its collar at every level first. A growing collar kills the isotropic comparison. For the refinement, test instead whether the allowed component estimates tolerate $D$ or a fixed moment $p>1$, and whether the covariance restricted to actual defect observations stays uniformly bounded. It also holds for Gaussian electromagnetism, so it cannot supply the infrared rate.
