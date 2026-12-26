---
name: Entropy lost to Gaussian noise from the original score
does: Control relative entropy dissipation by the predictable part of the pre-noise score.
use_when: Two positive Euclidean laws share a Gaussian channel and the reference is log-concave.
kind: comparison
field: Probability
status: proved
checked: CHECKED by Codex on translated normal laws and the finite-copy rank estimate
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-dimension-free-logarithmic-Sobolev-inequality-for-subgaussian-log-concave-measures-September-23-2026/paper.pdf §4, entropy loss lemma
found: 2026-12-22
---

## Statement

**PROVED** Let $p,q$ be smooth positive probability densities on $\mathbb R^d$, $q$ log-concave, $Y\sim p$, $w=\nabla\log(p/q)$, $I=E_p|w(Y)|^2<\infty$. Assume $H_0=D(p\|q)<\infty$ and $E_p e^{c|Y|^2}<\infty$ for some $c>0$. Let $H_r$ be relative entropy after convolving both laws with $N(0,rI_d)$. For independent standard normal $G$ and every $z>0$,
$$
 2(H_0-H_z)\le\int_0^z E_p\big|E_p[w(Y)\mid Y+\sqrt rG]\big|^2\,dr.
$$

## Why it works

**PROVED** Start $N$ independent copies at precision $b=1/z$. In each of $m$ additional Gaussian readings of precision $\delta=u/m$ project away the single joint direction separating the posterior means. Equal observed means cancel the linear term in the likelihood second moment $E e^{\delta X\cdot X'}$ for independent centered signals. The total extra entropy is $O_{N,b,p}(u\delta)$. The base posterior gains matrix curvature $B=bI+\delta\sum(1-P_i)$, with $P_i$ the discarded projections. Apply the anisotropic log-Sobolev bound and complete the square for the inverse $B^{-1}$.

**CHECKED** In the dual comparison use residuals of the minimizer with $P_i$ replaced by conditional expectations given **full** readings. Its multipliers on the successive martingale increments are $b/(b+j\delta)$ by minimizing $b|w-v|^2+j\delta|v|^2$. Residual blocks are centered and conditionally independent, each trace bounded by a conditional second moment of the one-copy score. A predictable rank-one projection costs at most the maximum such trace. Dividing by $N$ gives at most $K/N+2E[|w|^2 1_{|w|^2>K/2}]$ by splitting the conditional moments at $K/2$. First refine the mesh, then send $N$ and finally $u$ to infinity. The differences of the multipliers give the variance variable $r=1/(b+t)$.

## Limits

**CHECKED** For $q=N(0,I_d)$ and $p=N(h,I_d)$ the two sides are $|h|^2z/(1+z)$ and $|h|^2z$. The score being predicted precedes convolution. Independence after the retained adaptive readings would be unjustified. I did not reprove the posterior functional inequality or the later tensor limit.

## Tried on

- **ARGUED** Yang–Mills (2026-12-22), open only after changing variables. Test a separator likelihood against a convex reference after smoothing link coordinates. Kill a direct use with the reference on a sphere, which lacks positive Euclidean density. Even a valid entropy comparison with normalized laws leaves the two partition constants to recover.
