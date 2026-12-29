---
name: Choosing a covariance scale with only a second moment
does: Find a block length with little covariance drift, few large jumps and small discarded first moment.
use_when: A Markov approximation needs predictable quadratic variation but the second moments need not be uniformly integrable.
kind: multiscale
field: Probability and metric geometry
status: proved
checked: CHECKED by hand the telescoping, geometric series and conditional prediction bound. No Gaussian approximation or Lean archive checked.
source: https://github.com/fabricefoy/math/blob/d65daca5e8b490c75e4e24b9f5977c1b62060774/preprints/reusable-gates/reusable-gates.pdf §§8–9, pp. 11–12
found: 2026-12-28
---

## Statement

PROVED (stationary or dominated version). Let a homogeneous finite Markov chain start at $\nu$, possibly absorbing, with $\nu P^t\le\nu$ on live states for all $t$. Let $D$ be a Euclidean jump drawn with each transition, zero after absorption, $E_\nu|D|^2\le C$. Set $Q_j(x)=E[DD^T1_{|D|\le r_j}\mid x]$ (a fixed coordinate projection is allowed). For integers $J,m_0\ge2$, $0<\rho\le1$, set $m_j=m_0(2J)^j,\ n_j=Jm_j,\ r_j=\rho\sqrt{n_j}$. Let $B_l$ be the $2J$ successive length-$m_j$ averages of $Q_j$, $Z$ their mean and $d_j=E[\operatorname{avg}_l\Psi(B_l)-\Psi(Z)]$, $\Psi(x)=\sqrt{1+\|x\|_F^2}$. Among $0\le j<P$ some scale satisfies
\[
d_j+n_j\Pr_\nu(|D|>r_j)+\sqrt{n_j}E_\nu[|D|1_{|D|>r_j}]
\le(1+2C+2C/\rho^2+2C/\rho)/P.
\]
At that scale put $\Sigma=E[\pi_M(P_-)\mid X_{n_j}]$, where $P_-$ averages the first $J$ blocks and $\pi_M$ clips in Frobenius norm to radius $M\ge4$. On live middle states the expected future-block average of $\|\pi_M(B_l)-\Sigma\|$, weighted by the live indicator, is at most $4(1+M^2)^{3/2}\sqrt{2d_j}$.

## Why it works

CHECKED. Put $V_j=E\Psi(B_1)$. Apply domination to $\Psi-1$, then use the Lipschitz constant one when enlarging the cutoff. Thus $d_j\le V_j-V_{j+1}+E_\nu[|D|^2 1_{r_j<|D|\le r_{j+1}}]$. The bands are disjoint. For a fixed jump $x$, the active sums of $n_j,\sqrt{n_j}$ are bounded by $2|x|^2/\rho^2,2|x|/\rho$. For prediction, conditional independence of past and future allows replacing the conditional mean by the clipped past inside the norm for an upper bound. Compare both sides to $\pi_M(Z)$. For $D_\Psi$ the Bregman divergence,
$\|\pi_M(x)-\pi_M(y)\|\le\sqrt2(1+M^2)^{3/2}\sqrt{D_\Psi(x,y)}$ by strong monotonicity on the ball, outward radial gradient excess, and the unit lift $(1,x)/\Psi(x)$ whose squared chord is $2D_\Psi(x,y)/\Psi(x)$. The past-mean divergence plus the future mean divergence has expectation at most $2d_j$ by Jensen. Apply Cauchy–Schwarz.

## Limits

ARGUED. The time horizon grows geometrically in P. Small drift gives neither small covariance nor a small discarded second moment. Rare jumps can carry all the energy.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · Open as a diagnostic. On a stationary slice process use a gauge-invariant, physically smeared increment and compare effective covariance predicted at the middle slice. Reject as a gap argument if a free photon has the same prediction quality. A nonabelian estimate on the predicted matrix is still missing.
