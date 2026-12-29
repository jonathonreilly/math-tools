---
name: Approximate all noisy likelihoods by finitely many averages
does: Convert a Hilbert–Schmidt covariance tail and Gaussian domination into uniform L¹ approximation of signed observation densities.
use_when: The signal has divergent mean squared norm but its overlap with an independent copy stays bounded in variance.
kind: bound
field: Constructive field theory
status: proved
checked: CHECKED truncation, constants and a Gaussian obstruction via the product affinity (assistant)
source: https://mathpreprints.org/PDZFK.HPTZD/v1.pdf §§6.2–6.3, Lemmas 6.4–6.5 and (6.4)–(6.6), pp. 27–28
found: 2026-12-26
---

## Statement

PROVED in the source for blocks of a scalar field. CHECKED quantitative form. Let $X$ be a random vector in finite-dimensional Euclidean space with mean $\mu$ and
$$E\exp(f\cdot(X-\mu))\le\exp(f^TGf/2)$$
for all real $f$, where $G$ is positive semidefinite. Observe $Y=X+\xi$ with independent noise of law $\gamma=N(0,\tau^{-1}I)$, $\tau>0$. For any real weight $k$ on the underlying signal space independent of the noise jointly with $X$, $E k^2\le1$, write $p_k=dE[k\,1_{\{Y\in\cdot\}}]/d\gamma$. For an orthogonal projection $P$ fixing $\mu$, write $\Pi$ for conditional expectation given $Py$ under **noise alone**. Set
$$C_0=\operatorname{Tr}(G^2)+\mu^TG\mu+\sqrt{\mu^TG\mu}+\|\mu\|^2.$$
For every $M\ge1$,
$$\|p_k-\Pi p_k\|_{L^1(\gamma)}\le 2/M+2\sqrt{C_0/M}
 +M\sqrt{2\tau}\,e^{(\tau+\tau^2)M/2}\|(I-P)G\|_{HS}^{1/2}.$$
At fixed precision, a uniform $C_0$ and a uniformly vanishing tail for projections of growing but cutoff-independent rank suffice. This controls the integral against every bounded test of the data.

## Why it works

CHECKED. Covariance $C\le G$ follows by the second derivative at zero. Keep $A=\{X^TGX\le M,\ |\mu\cdot X|\le M\}$, whose complement has probability at most $C_0/M$. Replace $k$ by $l=k1_A1_{|k|\le M}$. Both maps into $L^1$ are contractions, giving the first two terms.

For an independent copy denoted by primes, Gaussian integration gives
$$\|p_l\|_2^2=E[ll'e^{\tau X\cdot X'}],\qquad
\|\Pi p_l\|_2^2=E[ll'e^{\tau X\cdot P X'}].$$
These identities use the likelihood $\exp(\tau y\cdot X-\tau\|X\|^2/2)$. At precision $2\tau$ with weight $1_A$, the first integral is bounded by $e^{(2\tau+2\tau^2)M}$ by conditioning on $X'$ and using domination. The second is smaller by projection. Subtract the identities at precision $\tau$ by orthogonality. Bound the exponential difference by the difference of arguments times the sum of exponentials, then apply Cauchy–Schwarz. The remaining factor is the root mean square of $X\cdot(I-P)X'$, equal to $\|(I-P)C(I-P)\|_{HS}\le\|(I-P)G\|_{HS}$. Take a square root to obtain the claim.

## Limits

CHECKED sharp obstruction to bounded rank for centered Gaussian signals. Suppose $C=G$, the operator norms stay bounded and $\operatorname{Tr}(G^2)\to\infty$. For $k=1$, any projections of bounded rank give error tending to two. On the discarded coordinates $\Pi p_1$ gives pure noise. For each eigenvalue $\lambda$ of the compressed covariance the Hellinger affinity factor is $(1+\tau\lambda)^{1/4}/\sqrt{1+\tau\lambda/2}$. Its log is $-(\tau\lambda)^2/16+O((\tau\lambda)^3)$ at zero and strictly negative away from zero. Interlacing preserves divergence of the sum of squares after bounded rank removal. The product tends to zero, forcing maximal $L^1$ distance. The source points out the critical dimension. I did not audit the lattice domination proof or the subsequent localization step.

## Tried on

- Yang–Mills mass gap (2026-12-26) · ARGUED · Open for smoothed invariant observations. Test the square sum before estimating any likelihood. In a four-dimensional unit box a Gaussian covariance proportional at large momentum to $|p|^{-2}$ costs a logarithm per ultraviolet range of fixed log length, so bounded rank fails. A filter of order $-s$ applied to the field gives the convergent radial tail $\int_1^\infty r^{-1-4s}dr$ for $s>0$. This benchmark gives neither Gaussian domination for Wilson observables nor enough retained information to control the unobserved transfer modes. If filtering destroys the needed conditional decoupling, stop.
