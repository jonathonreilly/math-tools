---
name: Weighted simplex and exterior jet cost
does: Force a small determinant by trading repeated transverse indices against expensive translated rows.
use_when: Every row comes from a short sum of Taylor tests and a large index already costs a small parameter.
kind: counting
field: Diophantine approximation
status: proved
checked: CHECKED by Codex by summing distinct-degree geometric series and verifying the two margins and cancellation of simplex volumes. The whole irrationality proof was not formalized.
source: §3, full-row minor https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-irrationality-exponent-of-pi-is-2-September-24-2026/build/sections/determinant.tex#L43-L151 | §3, translation and collisions https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-irrationality-exponent-of-pi-is-2-September-24-2026/build/sections/determinant.tex#L152-L336 | §3, comparison https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-irrationality-exponent-of-pi-is-2-September-24-2026/build/sections/determinant.tex#L337-L432 | §4, parameter choice https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-irrationality-exponent-of-pi-is-2-September-24-2026/build/sections/conclusion.tex#L9-L126
found: 2026-12-26
---

## Statement

PROVED determinant mechanism. CHECKED general finite version. Let \(M\) row vectors of length \(M\) be
\[
 R_i=\sum_{a\in A_i}\xi_{ia}\sum_{d\ge0}\lambda_{iad}C_{a,d},
\]
with finite lists of at most \(Q\) terms (for a repeated index, the two scalar coefficients are indexed by the occurrence), **common** vectors \(C_{a,d}\) with entries bounded by \(D\), and \(|\lambda_{iad}|\le U_i 2^{-d}\). For \(H>0,\nu>0\) suppose each term has a cost \(w(a)\ge b_i\ge0\) and \(|\xi_{ia}|\le\exp(EH-\nu(w(a)-b_i))\). Write \(\bar b=\sum b_i/(MH)\). Given \(0<A,\eta<1\), let \(D_A\ge1\) bound the number of distinct available indices costing at most \(AH\). Then
\[
 |\det R|\le M! \left(\frac{QD e^{EH}2^{1/4}}{1-2^{-1/2}}\right)^M
 \prod_i U_i\,
 \exp\left[-\min\left\{
 \frac{(\log 2)\eta^2 M^2}{4D_A},
 \nu MH(A(1-\eta)-\bar b)\right\}\right].
\]

## Why it works

For fixed translations with group sizes \(n_a\), any repeated \((a,d)\) kills the determinant. Thus total Taylor degree is at least \(\sum_a\binom{n_a}2\). Spend half the geometric decay here and sum the rest freely. This gives \(2^{M/4-\sum n_a^2/4}\). Absolute convergence follows from the entry bounds. If at least \(\eta M\) rows are cheap, Cauchy gives \(\sum n_a^2\ge(\eta M)^2/D_A\). Otherwise sum the scalar penalties. An independent check for \(r\) rows sharing an index is the exact sum of \(2^{-\sum d_i}\) over distinct degrees,
\(r!\,2^{-\binom r2}\prod_{j=1}^r(1-2^{-j})^{-1}\), obtained by sorting and summing gaps.

For the paper's use take [logarithmic jets](logarithmic-jets.md), \(w(a)=\sum_{i=1}^m w_i a_i,\ b_\rho=w(\beta)\) on row \((j,s,\beta)\). Then
\[
 \frac{M}{H D_A}\longrightarrow
 \frac{K\theta^m}{(m+1)v_0 A^m}
\]
for the exact cheap simplex count. The product of transverse weights cancels. Translate the approximate centers \(2\mathrm i j p_i/q_i\) to \(2\pi\mathrm i j\). All rows at \(a\) now test the same vector of entire functions \([u^a]P(e^z,z+u_1,\dots,z+u_m)\). Cauchy on radius \(100K\) gives the geometric decay for tests on \(|t|=1/2,\ z=2\pi\mathrm i j+\log(1+t)\), costing \(U_\rho=2^s\). With \(w_i=\lceil\log q_i\rceil\), approximation error \(q_i^{-\nu}\), truncate logs before \(T_i=\lceil F_0 w_i/v_0\rceil,\ F_0>2/\theta\). Terms using \(d_i\) omitted tails satisfy \(\sum d_i T_i\le s\), so their lost weight is at most \(H/F_0\). These are column-independent row coefficients.

Clearing column denominators while crediting \(q_i^{\beta_i}\) back to rows costs \(1-\bar b\) in units \(MH\), plus truncation and rounding errors. For \(\nu>2\), pick \(1/2<b<1-1/\nu,\ \theta=1-\delta,\ A=1-b\delta\) with small positive rational choices. Then \(A^2<\theta\) and \(\nu(A-\theta)>1-\theta\). Take \(\eta\) small. Choose \(A/\theta<C<1/A,\ A<B<\min(1/C,C\theta)\). With \(K=\lfloor C^m\rfloor,\ w_0=B^{-m},\ v_0=2K\theta^m w_0\), the collision ratio grows as \((B/A)^m/(2(m+1))\) while \(K/w_0,m/v_0\to0\). Fix truncation factor, then dimension, then denominators and finally let \(H\) grow.

## Limits

The determinant still needs a nonzero full-row minor, supplied separately by interpolation. A termwise entry expansion with coefficients depending on the column invalidates the repeated-vector argument. Changes triangular on an entire finite filtration can cease to be invertible on a selected subfamily. Keep indices \(e\) satisfying \(\sum e_i\log q_i\le H\) if the denominator budget is \(e^H\), rather than spending that budget in each coordinate.

## Tried on

- Yang–Mills (2026-12-26, ARGUED, open). Expand the exterior square of a half-transfer kernel in common boundary vectors. Only collisions **within** one minor disappear. Sum the squared minors over every pair and compare with the squared Hilbert–Schmidt mass. Kill the idea if disjoint cheap modes already carry appreciable weight. In Laurent series a remaining pole of order \(h\) requires retaining coefficients through \(h+m\) for output order \(m\).
- Irrationality exponent of \(\log 2\) (2026-12-26, ARGUED, untested). Check the cost of translating first coordinates at \(2^j\) before optimizing the simplex ratios.
