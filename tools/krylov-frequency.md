---
name: A frequency invisible to a block Krylov span
does: Separate every vector in a random polynomial span from a Gaussian target by one quadratic statistic.
use_when: The candidate is adaptive within a low-degree span while the target covariance has a higher harmonic.
kind: counterexample
field: Oracle complexity
status: proved
checked: Codex checked the cosine frequencies, failure probability and Fourier tail.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Subpolynomial-query-complexity-for-well-conditioned-log-concave-sampling-September-26-2026/article.pdf §9, block-span statistic and target separation
found: 2026-12-26
---

## Statement

PROVED. For integers $q\ge0$, $d>2q+1=n$ with $4q+1<2d$, put $\theta_k=(k-1/2)\pi/d$, $1\le k\le d$, $\Lambda_{kk}=(3+\cos\theta_k)/2$, $P_{kk}=\cos(n\theta_k)$ (diagonal matrices). Let $g_i$ be $q+1$ independent standard Gaussian vectors. If $\tau=40(q+1)^2/\sqrt d\le1/2$, with probability at least $0.99$ every $u$ in the span of $\Lambda^j g_i$, $0\le j\le q$, satisfies $|u^TPu|\le2\tau\|u\|^2$. Yet for $U\sim N(0,\Lambda^{-1})$, $r=3-\sqrt8$,
$$\left|\mathbb E U^TPU-d(-r)^n/\sqrt2\right|\le\sqrt2\,d r^{2d-n}/(1-r),\quad \operatorname{Var}(U^TPU)\le2d.$$

## Why it works

PROVED. Replace powers by $\cos(j\theta_k)$ times $1/\sqrt d$ at $j=0$ and $\sqrt{2/d}$ otherwise, multiplied by $(g_i)_k$ in each column of $B$. They span the same space. Half-grid cosine sums vanish at nonzero frequencies below $2d$. In $B^TPB$ all absolute frequencies lie between $1$ and $4q+1$. Hence $\mathbb E B^TPB=0$ and $\mathbb E B^TB=I$.

## Limits

CHECKED. Each Gram entry has variance at most $8/d$, so the sum of the two expected squared Frobenius errors is at most $16(q+1)^4/d$. Markov at $\tau^2$ gives the stated probability, and $1-\tau\ge1/2$ controls the denominator. Expand $2/(3+\cos\theta)$ in cosines with coefficients $\sqrt2(-r)^j$ for $j>0$. Only $j=n$ survives before $2d-n$. The tail is geometric. Useful separation needs signal larger than both the fluctuations and the span allowance. I did not rederive the adaptive Haar oracle reduction.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. It could refute a fixed-degree reconstruction of a propagator, but a hidden mode in a quadratic theory supplies no nonabelian mechanism.
