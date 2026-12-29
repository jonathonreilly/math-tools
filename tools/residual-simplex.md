---
name: Bounding a winning event by centered residual scores
does: Converts vanishing restricted moments and a conditional density ceiling into an upper bound on a winning moment.
use_when: Several one-sided competitor constraints leave an unbounded integration region but the residual means vanish.
kind: bound
field: Gaussian geometry
status: proved
checked: Codex integrated the simplex in arbitrary dimension and checked the covariance normalization
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Gaussian-Propeller-Bound-in-Every-Dimension-September-24-2026/main.pdf §4, Two competing scores and the following corollary
found: 2026-12-26
---

## Statement

**PROVED** for two Gaussian competitors. **CHECKED** extension. Let $T,U_1,\ldots,U_k$ be integrable real variables, $k\ge1$, with $\mathbb E T_+^{k+1}<\infty$. Assume the conditional law of $U$ given $T$ has Lebesgue density bounded by $M$ almost surely. If $K\subset\{T\ge0,\ U_i\le T\ \forall i\}$ and $\mathbb E[1_K U_i]=0$ then
\[
\mathbb E[1_K T]\le M\frac{(k+1)^{k+1}}{(k+1)!}\mathbb E T_+^{k+1}.
\]
For $k=2$, $T$ standard normal independent of centered Gaussian $(Y_1,Y_2)$ with positive covariance determinant $D^2$, set $U_j=Y_j/(t(1+a_j))$, $t>0,a_j>-1$. If $\mathbb E[1_KT]\ge 3t/(2\sqrt{2\pi})$ then $D\le3t(1+a_1)(1+a_2)/\pi$.

## Why it works

Add $\sum_i U_i$ inside the restricted integral, take the positive part, and enlarge to the half-spaces. At $T=s\ge0$ substitute $x_i=s-U_i$. The integral is bounded by $M$ times the volume of the positive $(k+1)$-simplex with coordinate sum at most $(k+1)s$, using an extra coordinate for the positive part. **CHECKED** for two variables $M=t^2(1+a_1)(1+a_2)/(2\pi D)$ and $\mathbb E T_+^3=2/\sqrt{2\pi}$.

In the paper $T$ points along the smallest winning centroid and $Y_j$ are orthogonal score residuals. The centroid equations give the zero moments. For three residuals with nonpositive correlations, variance of the standardized sum gives $\sum_{j<k}|\rho_{jk}|\le3/2$, so $\sum_{j<k}(1-\rho_{jk}^2)\ge3/2$. This obstructs simultaneous small pair determinants.

## Limits

No independence is needed beyond the conditional density bound. Unconditional means do not suffice. With imperfect centering add $\sum_i|\mathbb E[1_KU_i]|$ to the upper bound. A degenerate pair gives no finite density test.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, untested. For a block event defined by competing flux scores, use symmetry under its stabilizer to force zero restricted first moments. Reject if the stabilizer fixes a residual vector or if collinear holonomies cause uncontrolled conditional density. No spectral estimate follows from this step alone.
