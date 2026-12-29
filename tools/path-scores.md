---
name: Translation of a confined path by conditional scores
does: Bounds total variation for shifting a whole path using the sum of its conditional score variances.
use_when: Successive transitions resample one direction and the perturbation moves earlier states too.
kind: comparison
field: Discrepancy and probability
status: proved
checked: CHECKED by Codex — derived the score identity and checked the curvature moment and total variation factors.
source: https://hexagonmath.org/2612.09639v1 §3, confined path lemma
found: 2026-12-28
---

## Statement

PROVED. Fix unit vectors $a_1,\dots,a_n\in\mathbb R^d$ in any order, $B,\eta>0$. There is an even probability density $P$ on $(x_0,s)\in\mathbb R^{d+n}$ supported where every $x_j=x_0+\sum_{i\le j}a_i s_i$ including $x_0$ lies in $[-B,B]^d$. Simultaneously for every $c\in\mathbb R^n$, with $h_j=\sum_{i\le j}a_i c_i$,
$$d_{\rm TV}(P,P+(0,c))\le \eta+\frac{\pi}{B}\sqrt{\sum_j[(a_j^T h_j)^2+\sum_r a_{rj}^2 h_{jr}^2]}.$$
Here TV is half the density $L^1$ distance.

## Why it works

Resample the coordinate along $a_j$ from a common product density proportional to $e^{-F}$, starting in that law. Its line normalizer is unchanged along $a_j$, so the denominator may be shifted by $h_j$ instead of $h_{j-1}$. CHECKED. The joint log derivative is a sum of $-Y_j+E(Y_j\mid x_0,\ldots,x_{j-1})$, $Y_j=h_j^T\nabla F(x_j)$. Cross terms vanish by conditioning. A line Poincaré bound with curvature $\lambda$ costs $1/\lambda$ times the second moment of $a_j^T\nabla^2F h_j$. Independence in each stationary slice splits this into squared mean and diagonal variance.

Use potential $-4\log\cos(\pi x/(2B))$ per coordinate with quadratic continuation matching value and slope at $\pm(B-\delta)$, curvature $\lambda=\pi^2/B^2$ outside. Inside, squared curvature times density before normalization is $\lambda^2$. The normalizer is at least $3B/4$, so the second moment is at most $(8/3+1)\lambda^2$. Integrating the density derivative costs half the square root of Fisher information. Choose $\delta$ so escape has probability below $\eta/2$ and condition, paying twice that probability.

## Limits

The law is constructed for the columns. An interacting stationary law needs a new Hessian estimate and a justified change of variables. Conditioning may be expensive in high dimension. The discrete ordering result is separate.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. Open diagnostic. For coupled link heat baths compare a transported history across a seam with its unshifted law. First compute the conditional covariance of the log-density derivative after projecting gauge directions. Reject if its sum grows with the area or is equally small in the abelian control without any later nonabelian step. See [slice-affinity](slice-affinity.md) for the conditional trace comparison and the obstruction to using only a fixed number of layers.

CHECKED. A single-link test already excludes a fixed uncompensated angular motion. Represent a link by $u\in S^3$ with Haar law tilted by $\exp(\kappa e\cdot u)$, where $\kappa=\beta$ times the norm of the staple sum and $e$ is its unit direction. This follows by linearity of the real part in the quaternion link with neighbours fixed. Rotate $e$ at unit speed toward a perpendicular unit $v$. The normalizer is fixed, so the score is $\kappa v\cdot u$. Differentiate the Haar integral of $(v\cdot u)\exp(\kappa e\cdot u)$ in the rotation of $u$ with $X(e\cdot u)=v\cdot u$ and $X(v\cdot u)=-e\cdot u$. It gives
$$\operatorname{Var}(\kappa v\cdot u)=\kappa E(e\cdot u).$$
The mean tends to one as $\kappa\to\infty$ by comparing the mass outside any fixed cap with that of a strictly smaller cap around $e$. Hence angular speed $\theta$ costs asymptotically $\kappa\theta^2$ in the score variance. A zero staple has zero directional cost. The circle gives exactly the same identity.

ARGUED. For sequential normalized rotations with predictable residual speeds $\theta_i$ and no other density changes, conditional centering adds the costs $E[\kappa_i\theta_i^2 E_i(e_i\cdot u_i)]$. Try minimizing this sum over compatible compensating rotations subject to a fixed change at the seam. Require a bound uniform in lattice spacing even for a growing number of links. Pure gauge motion must be factored out. A large cost defeats this estimate, without giving a lower bound on TV itself.
