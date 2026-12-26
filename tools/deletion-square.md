---
name: Suppressing a mark by cancellation across subset sizes
does: Make a deletion quadratic form arbitrarily small at fixed unmarked mass and fixed support budget.
use_when: Under a mark, a subset containing the marked point loses it and coincides with a subset one level down.
kind: bound
field: Analytic number theory
status: proved
checked: CHECKED by reader for scaling, deletion multiplicity, cutoff loss and an extra tapered version. The arithmetic error estimates were not audited.
source: §3 https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Positive-lower-density-of-large-prime-gaps-September-25-2026/main.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Positive-lower-density-of-large-prime-gaps-September-25-2026/build/sections/04-weights.tex#L32-L131 | §4 https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Positive-lower-density-of-large-prime-gaps-September-25-2026/main.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Positive-lower-density-of-large-prime-gaps-September-25-2026/build/sections/05-cancellation.tex#L10-L181
found: 2026-12-26
---

## Statement

PROVED · Fix \(\lambda>0\). Put \(a_j=\lambda^j/j!\), and let \(T\) integrate the last variable on the positive orthant. For increasing finite \(k\) one can choose symmetric real smooth \(f_j\) compactly supported inside \(t_i>0,\ \sum t_i<1/8\), \(1\le j\le k\), with \(f_0=f_{k+1}=0\), such that
\[
 w=\sum_{j=0}^k a_j\|f_j\|_2^2\to1,\qquad
 v=\lambda\sum_{j=0}^k a_j\|f_j+Tf_{j+1}\|_2^2\to0.
\]
The scalar norm is absolute value. CHECKED · The construction works with **any** fixed positive support budget \(\tau\) in place of \(1/8\) for these forms.

PROVED · The intended application squares a signed sum over unordered subsets. When the mark forces a divisor to be one, its coordinate in a cumulative integral is zero. Each surviving subset has exactly two possible sources, itself and its union with the mark. Differentiating in the surviving variables gives \(f_j+Tf_{j+1}\), with no factor \(j+1\). For unmarked unequal sets a singleton forces a derivative onto a vanishing face.

## Why it works

PROVED · Choose \(0<b<c<\tau\) and smooth compactly supported \(g\ge0\) in \((0,\infty)\) with \(\int g^2=1,\ \int g=\sqrt\lambda,\ \mu=\int ug^2<b\). Start with a smooth truncation of \(1/u\), equal to it on \([1,R]\), bounded by it and supported in \([1/2,2R]\). Normalize in \(L^2\), then dilate preserving that norm to fix the integral. The mean is at most \(\lambda\log(4R)/\log^2 R\). Put \(Q_j=k^{j/2}\prod g(kt_i)\). On the top \(r=\lfloor\sqrt k\rfloor\) levels take
\[
 f_j=(-1)^j Q_j\,\chi(\textstyle\sum t_i)/\sqrt{r a_j},
\]
zero elsewhere, with smooth \(0\le\chi\le1\) equal to one through \(b\) and zero from \(c\) on. Then \(TQ_{j+1}=\sqrt{\lambda/k}Q_j\). With \(B=\sup\operatorname{supp}g,\ d=b-\mu,\ \sigma^2=\operatorname{Var}_{g^2}(u)\), for \(k\ge2B/d\),
\[
 1-w\le\sigma^2/(kd^2),\qquad v/\lambda\le2/r+(r/k)^2+4\sigma^2/(kd^2).
\]
CHECKED · Under \(Q_j^2\) the sum has variance at most \(\sigma^2/k\). Below \(b-B/k\) the entire deletion integral sees cutoff one. The interior residual is then \(1-\sqrt{(j+1)/k}\), elsewhere at most one. The two ends cost \(1/r\) each.

CHECKED · An extra refinement by hand. Replace \(1/\sqrt r\) by unit Euclidean norm tent coefficients \(h_j\) on \(2m-1\) top levels, proportional to \(1,2,\ldots,m,\ldots,2,1\), zero outside. Their squared difference sum including the ends is \(6/(2m^2+1)\) by summing squares. On the good event split \(h_j-\sqrt{(j+1)/k}h_{j+1}\) into difference and drift. Squaring costs at most twice each square. On the bad event use \((h_j+h_{j+1})^2\) and sum. Thus \(v/\lambda\le12/(2m^2+1)+8m^2/k^2+16\sigma^2/(kd^2)\) for \(2m\le k\). Taking \(m=\lfloor\sqrt k\rfloor\) gives order \(1/k\). The integer sum of squares in the tent normalization is also kernel-checked as tent. See the [Lean source](../work/openai/b36/Checks.lean) and output.

## Limits

PROVED · Freeze a finite family before taking the arithmetic limit. The detector second moment must stay bounded independently of the suppression tolerance. The fourth moment of the signed sum need only be finite for that family. CHECKED · This is an existence bound for a small quotient. It cannot upper-bound every vector's quotient.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, failed as a direct gap test. A trial vector with small marked mass can ignore the entire low-energy subspace. Even a rank-one mark with a large kernel passes. A trace application would need an identity accounting for all sectors and the normalization cost of removing the weight.
- Poisson law for primes in logarithmic intervals (2026-12-26) · ARGUED, untested. Seek joint deletion forms for several marked intervals. The one-sided detector estimate alone gives no asymptotic empty-interval probability.
