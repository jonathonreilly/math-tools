---
name: Strong endpoint summation from displaced scale budgets
does: Turns two nearby moment bounds and a shifted summable energy into a strong norm with no count of scales.
use_when: Bilinear interactions of unequal widths place their two factors in different energy bins.
kind: multiscale
field: Oscillatory integrals
status: proved
checked: Codex checked the displaced exponent gain and the two geometric summations
source: https://arxiv.org/pdf/2612.36896v1 §§7–8, Proposition 7.1, Lemma 8.1 and (8.2), pp. 32–35
found: 2026-12-28
---

## Statement

PROVED in Lemma 8.1 for \(r=n\). CHECKED general form. On a measure space take \(1\le r<\infty,\ 0<s_-<r<s_+<\infty\), \(E_b\ge0,\sum_{b\in\mathbb Z} E_b<\infty\), integer shifts \(d_k\), and nonnegative \(V_{b,k}\) for \(k\ge0\). If for \(s=s_\pm\),
\[
 \int V_{b,k}^s\le A\,2^{-ck}2^{b(s/r-1)}(E_b+E_{b+d_k}),\quad c>0,
\]
then \(\|\sum_{k,b}V_{b,k}\|_r\le C(r,s_\pm)(A\sum E_b)^{1/r}/(1-2^{-c/r})\).

## Why it works

CHECKED. For \(t_i=2^{i/r}\) apportion the threshold to bins in proportion to \(2^{-\delta|b-i|}\), \(0<\delta<\min_\pm|1/s_\pm-1/r|\). If the sum exceeds \(t_i\), some bin exceeds its share. Use \(s_-\) when \(b>i\), \(s_+\) otherwise. Multiplication of the tail probability by \(t_i^r\) leaves the factor
\(2^{(b-i)(s/r-1)+s\delta|b-i|}\), summable in \(i\). Sum the dyadic distribution integral, translate the energy index and sum norms in \(k\).

PROVED in the application. With \(q=2n,d_k=nk,s=p/2\), take reciprocal Hölder exponents \(1/a_1=1/p+\sigma,\ 1/a_2=1/p-\sigma\) on the shifted and original bins. The leftover exponent in \(k\) before powering is \(n(1/q-1/p-\sigma)+\varepsilon<-n\sigma/4\) if \(|1/p-1/q|<\sigma/2\), \(\varepsilon<n\sigma/4\).

## Limits

Uniform control at the endpoint alone does not give two summable tails. No gain follows from a shift without estimates for both nearby exponents. I did not verify the decoupling inputs or full sharpness proof.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. Open for summing two-scale errors in blocked couplings. First derive off-diagonal decay at two nearby exponents and verify that total energy is independent of mesh. A constant budget per scale costs a logarithm. The summation itself works for U(1), so only a group-sensitive estimate before summation could help.
