---
name: A shared divisor becomes a short additive shift
does: Turn a squared bilinear constraint into a sum of shifted pairs while retaining coprimality and transported labels.
use_when: Two coefficients share both the second factor and a large divisor of a translate, and estimates are available for short additive lags.
kind: comparison
field: Analytic number theory
status: proved
checked: CHECKED by Codex. Lean verifies both signed integer directions, the explicit inverse with Bézout coefficients and a failure example. Fourier tails in the applications were not checked.
source: Type II, determinant parametrization https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Weighted-Dilation-Graphs-Smooth-Shifted-Primes-and-Totient-Fibers-September-24-2026/build/sections/05-type-ii.tex#L337-L379 | Off-diagonal inverse https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Prime-Predecessors-with-an-Even-Number-of-Prime-Factors-September-17-2026/build/sections/05-type-ii.tex#L303-L348 | Identifying the two endpoints https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Prime-Predecessors-with-an-Even-Number-of-Prime-Factors-September-17-2026/build/sections/05-type-ii.tex#L427-L481 | Graph reindexing and fixed multipliers https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/build/sections/graph.tex#L14-L88
found: 2026-12-26
---

## Statement

PROVED with opposite shift conventions in the papers. CHECKED common version. For \(\sigma\in\{-1,1\}\) take positive integers \(a,b,c,n,u,v\) with \(a\ne b\) and
\[
 an=cu+\sigma,\qquad bn=cv+\sigma.
\]
Then \(b-a=ck,\ v-u=kn\) for a unique nonzero integer \(k\). On restricting to \(\gcd(a,|k|)=1\), this is a bijection to the data
\[
 z=bu,\qquad z+\sigma k=av,\qquad
 c=(b-a)/k\in\mathbb Z_{>0},\qquad \gcd(a,|k|)=1
\]
with both factorizations positive and \(cu+\sigma>0\). Transport all size restrictions through these formulas. In particular \(|b-a|\le T c\) costs only \(0<|k|\le T\).

If \(L\) is invariant under multiplication by the particular \(a,b,c\) on the ranges used, the pair \(L(an-\sigma),L(bn-\sigma)\) becomes \(L(z),L(z+\sigma k)\) in that order. No general multiplicativity is required. If a sign or a weight reads only valuations at a set of primes, it suffices for \(a,b\) to avoid those primes to transport it from \(u,v\) themselves.

## Why it works

Cross multiply and subtract. In fact \(k=\sigma(av-bu)\). Conversely \(a(v-u)=k(cu+\sigma)\). Take \(ra+tk=1\). The inverse is the integer
\[
 n=r(cu+\sigma)+t(v-u),
\]
which satisfies \(an=cu+\sigma\) and \(kn=v-u\). This proves the second equation too. The proof works for negative \(k\). For \(c=2e\) with \(e\) to be reconstructed, require \(b\equiv a\pmod{2|k|}\) and the correct sign. If both coefficients are units modulo \(2|k|\), character orthogonality separates that congruence with total coefficient mass one.

The useful switch is to pair each quotient with the *other* coefficient. After separating weights, \(\alpha_a\overline{\alpha_b}w_u\overline{w_v}\) groups as \((\overline{\alpha_b}w_u)(\alpha_a\overline{w_v})\). This keeps the original directional coefficient in both convolutions. A common completely multiplicative real sign on \(cu,cv\) loses its \(c\)-factor on multiplication because its square is one, even for overlapping prime factors.

## Limits

For \(\sigma=1,\ a=2,\ b=6,\ c=2,\ k=2,\ u=1,\ v=4\), the cross products differ by two but \(n=3/2\). The lost divisibility is real. In the manuscripts rough coefficients with every prime factor greater than \(T\) protect the inverse. In the consecutive-integer application, the multipliers are fixed before the asymptotic limit. Uniformity for growing multipliers needs a new argument. Separating a nonsmooth reconstructed cutoff can cost more than the short-shift saving.

## Tried on

- Yang–Mills (2026-12-26, ARGUED, no direct use). Two replicas sharing a boundary field give no divisibility constraint or small scalar determinant. Reordering their holonomies need not preserve the label, as [ordered cycles](ordered-cycle.md) illustrate.
- Binary Chowla and shifted multiplicative correlations (2026-12-26, ARGUED, untested). Use with a rough bilinear decomposition to convert a common congruence into a family of shifts. Check the exceptional small-prime divisors and the uniformity cost in the lag before invoking an averaged correlation bound.
