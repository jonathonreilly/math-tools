---
name: A positive separator from a sparse Fourier projection
does: Build a nonnegative difference test whose centered cross-block norm is smaller than its mean off zero.
use_when: Two supports are complementary, balanced, and nearly distinguished by a small set of Fourier modes.
kind: bound
field: Additive combinatorics
status: proved
checked: CHECKED by Codex by recomputing the scalar sign, half-norm estimate and second-order loss. Large sieve and progression estimates excluded.
source: Supply of transforms, local contraction and truncation https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/the-additive-indecomposability-of-the-primes-September-24-2026/build/sections/05-supply.tex#L181-L376
found: 2026-12-26
---

## Statement

PROVED. Use counting inner products on \(\mathbb F_p\), \(p\) prime. Partition into \(S,T\), \(1/3\le\sigma=|S|/p\le2/3\). Put \(F=(1_S-\sigma)/\sqrt{\sigma(1-\sigma)}\). Take symmetric \(E\subset\mathbb F_p^\times\) with \(|E|\le\epsilon p\) and Fourier projection \(\Pi\) onto \(E\) satisfying \(\|(1-\Pi)F\|\le\epsilon\sqrt p\). Set \(t=.85,\ b(x)=t p^{-1}\sum_{h\in E}\exp(2\pi ihx/p)\). Let \(h(x)=(1+ub(x))(1+vb(x))\), \(K_{xy}=h(x-y)\), \(U\) the mean of \(h\) off zero. Write \(a_R=1_R/|R|\), and \(Q_R\) for orthogonal projection onto functions supported on \(R\) with sum zero. On scalar plus centered coordinates use
\[
 L=\begin{pmatrix}a_S^*K a_T&a_S^*KQ_T\\Q_SK a_T&Q_SKQ_T\end{pmatrix}.
\]
For sufficiently small absolute \(\epsilon\) and sufficiently large \(p\), \(\|L\|,|U|\le1+C/p\) for \(|u|,|v|\le1.03\). At \(u=v=1\), \(h\ge0,\ U=1+O(\epsilon/p)\), and \(\|L\|\le U(1-1.6/p)\).

## Why it works

The linear kernel is \(t\Pi\). The two normalized indicators have opposite \(F\)-components whose coefficients multiply to \(-p^{-2}\), so the scalar correction at \((1,1)\) is \(-2t\|\Pi F\|^2/p^2\). Disjoint centered spaces give
\(\|Q_S\Pi Q_T\|=\|Q_S(\Pi-I/2)Q_T\|\le1/2\).
The entrywise square kernel has norm at most \(t^2|E|/p\) by counting pairs of frequencies at a fixed sum. Hence the centered block has norm below .95 and the side blocks cost \(O(\epsilon/\sqrt p)\), since \(Q_RF=0\). The two-by-two norm comparison charges the latter only quadratically across the fixed gap. Subtract the zero term from the full means of \(b,b^2\) to see that both off-zero means are \(O(\epsilon/p)\). The margin from \(2t=1.7\) pays for these losses.

For a product of local tests one can truncate the polynomial separately in \(u,v\) to degree \(K_0\) before evaluation at one. The scalar test remains a square of a truncated subset sum. Cauchy bounds on radius 1.03 give a tail bounded by a constant times \(1.03^{-K_0}\prod_p(1+C/p)\) for the tensor operator.

## Limits

The scalar coordinate uses the uniform probability vector, not the unit constant vector. The asserted saving is relative to the off-zero mean. The product needs enough reciprocal prime mass to beat any global centered energy losses. Sparse modes without capture of \(F\) give no sign.

## Tried on

- Yang–Mills (2026-12-26, ARGUED, untested). Try a low character projection separating complementary classes of slab holonomies, with a nonnegative squared test. Check its scalar deficit relative to the Wilson mean and the side-block errors at successive cutoffs. One-site Haar calculations also apply to U(1) and cannot supply the missing dynamical estimate.
- Inverse large sieve (2026-12-26, ARGUED, open). Test whether unusually sparse local spectra obstruct density for sets with near-half residue support. A lower bound against the positive separator must replace coverage of the primes.
