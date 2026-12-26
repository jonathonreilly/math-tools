---
name: A second-order trace bound for weighted perfect matchings
does: Control a hafnian by separating one principal direction from all other large eigenvalues.
use_when: A logarithmic loss per exposure is too costly and the second-order term must cancel another expectation.
kind: bound
field: Matching entropy
status: proved
checked: Codex by hand, the conjugate null vector, radial integral and auxiliary exponential-moment absorption
source: https://hexagonmath.org/2612.08151v1 §8 Gaussian completion and weighted matching proposition, §10 cancellation
found: 2026-12-26
---

## Statement

PROVED by the paper. Let $M$ be real symmetric entrywise nonnegative of even size $k\ge2$, with spectral norm 1 and eigenvalue 1. Let $P(M)$ sum over perfect matchings the product of their edge entries. There are absolute $C,\delta_0,\Lambda_0>0$ such that for $0<\delta\le\delta_0,\ \Lambda\ge\Lambda_0$,
$$
 \log P(M)\le-k/2+\tfrac14\operatorname{tr}(M^2)
 +C\left(1+k/\Lambda^2+\operatorname{tr}M+
 \sqrt\delta\,\operatorname{tr}(M^2)+\delta^{-4}\log\Lambda\,(\operatorname{tr}(M^4)-1)\right)
$$
with $\log0=-\infty$.

## Why it works

PROVED. Use Wick with imaginary square roots of negative eigenvalues. Split modes at absolute eigenvalue $\delta$ into a high vector $h$ and low covariance $B$. Complete the low Gaussian with $w_i=1/h_i$ for $1/2\le|h_i|\le3/2$, zero elsewhere. The quadratic log determinant supplies the quarter-trace. CHECKED. Both $h,\bar h$ lie in the kernel of $B$, so $\Gamma=(I+B\operatorname{diag}(w_i^2))^{-1}B$ kills both and $w^T\Gamma w=(w-\bar h)^T\Gamma(w-\bar h)$. The latter costs $O(\delta\sum_i(|h_i|-1)^2)$, absorbed by radial slack.

The low remainder uses a positive control $T$ with squared gradients bounded by $C\delta T$. CITED Pisier rotation yields $\psi(s)\le sET+\psi(C'\delta s^2)$ for $\psi=\log E e^{sT}$. At $s=O(\delta)$ convexity absorbs the second term if finite. CHECKED. For high rank $r$, $r-1\le\delta^{-4}(\operatorname{tr}M^4-1)$. Integrate the principal coordinate against $\exp[-c(\sqrt{y^2+a^2}-\sqrt k)^2]$, with $a$ the remaining radius. The interval $|y|\le a$ costs $2a$, and outside the derivative of the radius has modulus at least $1/\sqrt2$. This avoids paying $\log\Lambda$ for the principal eigenvalue.

## Limits

The absolute constants are existential. The determinant square root is continued from zero along the matrix path. A pointwise principal scalar square root can change sign after winding. I did not check all Taylor majorants, trace estimates, or the full enumeration proof.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Open as a remainder estimate. Remove the vacuum direction exactly before summing a Gaussian expansion of a blocked transfer kernel. First check whether the residual fourth trace is bounded without a volume factor and the odd terms cancel in the paired volumes. A matching partition function has no established identification with the Wilson integral.
