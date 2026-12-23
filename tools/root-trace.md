---
name: Summing alternating slopes by a differentiation trace
does: Bounds a uniform exponential derivative norm using common-zero contact and a trace over a moving level set.
use_when: An alternating extremal function is known but its individual contact points are inaccessible.
kind: bound
field: Approximation theory
status: proved
checked: Codex checked the contact count, trace sign, integration and arithmetic progression
source: https://hexagonmath.org/2612.05868v1 §2, Lemma 2.1 and equations (3)–(4), pp. 3–5
found: 2026-12-22
---

## Statement

PROVED · For \(0=\lambda_0<\lambda_1<\dots<\lambda_n,\ n\ge1\), set \(\delta=\min_{1\le i\le n}(\lambda_i-\lambda_{i-1})\), \(\sigma=\sum_i\lambda_i\). On the real or complex span of \(e^{-\lambda_i x}\) with the uniform norm on \([0,\infty)\), the differentiation norm \(M_0\) satisfies
\[
 4(\sigma-\lambda_n)+2n\delta\le M_0\le4\sigma-2n\delta.
\]
Either equality requires and is attained by equal spacing. Deleting the constant strictly lowers the norm.

## Why it works

PROVED · A norm-one alternating function \(T\) starting at \(+1\) has contacts from zero to infinity. Interpolation at them has derivative weights with alternating signs, so \(M_0=-T'(0)\) by right translation. The weight at infinity is nonzero.

CHECKED · At a level \(-1<y<1\), put \(g=T-y\) with roots \(z_i\). Interpolate there with cardinal functions \(L_i\) in the space omitting the constant. For \(R=g/L_i\) cancel the other \(n-1\) common zeros. Then \(R'\ne0,\ R''/R'\ge\delta\). Indeed a stationary point exceeds the exponential zero count. Matching \(R\) to \(A+B e^{ax}\) through second order for \(0<a\le\delta\) forces \(n+2\) zeros after multiplying back. The shifted coefficients of \(L_i\) alternate, with one original rate between successive shifted ones, so at most \(n+1\) sign changes occur. Identity forces equal spacing \(a\). Use the limit at \(+\infty\) and let \(a\uparrow\delta\).

Thus \(g''/(2g')\) at \(z_i\) is at least \(L_i'(z_i)+\delta/2\). The sum of the latter derivatives is the trace \(-\sigma\). Reverse and negate rates for the opposite bound. For \(K(y)=\sum_iT'(z_i)\), \(K'=\sum_i g''(z_i)/g'(z_i)\). Only the contact at zero contributes to \(K(1^-)-K(-1^+)=-M_0\). Integration gives both constants. Equal spacing gives \(2n^2\delta\).

## Limits

The argument orders real rates. I did not verify the separate near-extremizer classification. The sum of rates can diverge under spectral truncation.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Failed as a direct cutoff-uniform bound. Truncating a transfer trace to more levels inflates \(\sigma\). A finite signed residual with uniformly bounded total rate would be needed.
- Newman's inequality for complex exponents · ARGUED · The trace still makes sense. The contact count for oscillatory functions is the first obstruction.
