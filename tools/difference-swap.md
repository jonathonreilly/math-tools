---
name: Exchanging the differences of an autocorrelation square
does: Convert a mixed Fourier square into an average of squared correlations against phase-increment laws without another Cauchy inequality.
use_when: A coefficient sequence is reused on a parallelogram and a second squaring would cost too much density.
kind: bound
field: Additive and analytic number theory
status: proved
checked: CHECKED the finite Fourier identity, signs and scale factors by direct expansion. Neither the full convolution theorem nor the prime distribution exponent was verified.
source: https://hexagonmath.org/2612.09689v1 §3, Keeping the autocorrelation
found: 2026-12-29
---

## Statement

PROVED. Use $e(t)=\exp(2\pi it)$ and normalized Fourier transform with negative phase on $\mathbb F_p$, $p$ prime. Let $N\ge1$, $b_n$ finitely supported on the integers, $\xi:\mathbb F_p\to\mathbb F_p$, $H\subseteq\mathbb F_p$, and average $m$ over a finite nonempty integer set. Put
$$W_k(t)=N^{-1}\sum_n b_{n+k}\overline b_n e(nt),\qquad
\chi_z(h)=1_H(h)e(z\xi(h)/p).$$
Let $\mu_v$ be the image of the uniform average on $(m,h)$ restricted without renormalizing to $h,h+mv\in H$, under $m(\xi(h+mv)-\xi(h))/p\bmod1$. Then
$$\mathbb E_m N^{-1}\sum_{k,\lambda}|\widehat\chi_{mk}(\lambda)|^2|W_k(m\lambda/p)|^2
=N^{-1}\sum_v\int|W_v|^2\,d\mu_v.$$
Here $k,v$ range over integers and $\lambda$ over the field. For $|b|\le1$ supported in $[1,2N]$, the right side is $\ll N^{-1}\sum_{|v|\le2N}\sup_t\mu_v([t-1/N,t+1/N])$.

## Why it works

CHECKED. The coefficient of $e(vt)$ in $|W_k|^2$ is $N^{-2}\sum_n b_{n+k+v}\bar b_{n+v}\bar b_{n+k}b_n$, invariant under swapping $k,v$. Summing over $\lambda$ sets the two arguments of $\chi$ apart by $mv$. The remaining phase is linear in $k$, so summing in $k$ reconstructs the other square exactly. On a partition into arcs of length about $1/N$, the sum of suprema of $|W_v|^2$ is bounded by a constant times $N\|W_v\|_2^2+N^{-1}\|W_v'\|_2^2=O(1)$ by Parseval.

## Limits

Do not replace the four factors by their absolute values before exchanging the differences. An arbitrary second sequence in one slot can break the symmetry.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. A scalar, translation-invariant slab correlation might admit the same rearrangement. The constant-label test gives a point mass and no saving. The positive scalar identity also holds for U(1), so it needs a separate nonabelian estimate. No direct use yet.
- Elliott–Halberstam conjecture (2026-12-29) · A candidate for preserving density in bilinear dispersion bounds. The paper treats a fixed residue and a much smaller modulus range. Open.
