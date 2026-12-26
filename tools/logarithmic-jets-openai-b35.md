---
name: Separated weights for logarithmically sheared jets
does: Prescribe weighted Taylor coefficients at many logarithmic centers with one bounded-degree polynomial.
use_when: The weights must be chosen successively before the centers are known, and dimension counting does not exclude special curves.
kind: construction
field: Diophantine approximation
status: proved
checked: CHECKED by Codex from the primary proof for weight separation, contact contradiction and filtration direction. Rees and vanishing inputs not independently proved.
source: §2, separated-weight interpolation https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-irrationality-exponent-of-pi-is-2-September-24-2026/build/sections/interpolation.tex#L1-L62 | §2, curve inequality https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-irrationality-exponent-of-pi-is-2-September-24-2026/build/sections/interpolation.tex#L178-L426 | §2, blow-up and jets https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-irrationality-exponent-of-pi-is-2-September-24-2026/build/sections/interpolation.tex#L427-L584
found: 2026-12-26
---

## Statement

PROVED in the manuscript. Fix integers \(m,K\ge1\) and positive rationals \(w_0,v_0,\theta\) such that \(\theta<1,\ K\theta^m<1,\ K(w_0/v_0)\theta^m<1\). Choose positive rational \(w_1,\ldots,w_m\) successively sufficiently large as below. Put \(W=(w_0,\ldots,w_m)\), \(V=(v_0,w_1/\theta,\ldots,w_m/\theta)\). For every \(i\ge1\) the complex numbers \(c_{ji}\), \(0\le j<K\), must be pairwise distinct as \(j\) varies. Then for all sufficiently large integer multiples \(H\) of a fixed weight-dependent integer the following linear map is onto. Take complex polynomials in \(Y,X_1,\ldots,X_m\) supported on exponents of \(W\)-weight at most \(H\). Return the coefficients of \(V\)-weight **strictly below** \(H\) in each of
\[
 P(1+t,c_{j1}+u_1+\log(1+t),\ldots,c_{jm}+u_m+\log(1+t)).
\]
Weight is dot product with the exponent. The lower bound on \(H\) can depend on the centers.

Choose rational \(\sigma>0\) so that multiplying the two volume ratios above by \((1+3\sigma)^m,(1+3\sigma)^{m+1}\), respectively, leaves them below one and \((1+\sigma)\theta<1\). Put \(C=\max_{1\le k\le m}2k!((m+2)/\sigma)^k\). For subsets of \(\{0,\ldots,m\}\) of equal size from 1 to \(m\), impose
\(\prod_A w_i>C\prod_B v_i\)
whenever the largest differing positive index belongs to \(A\). At that index all higher common indices contribute only fixed factors \(\theta\).

## Why it works

On a normalized complete curve sum over points the maximum of zero and the coordinate pole orders divided by \(w_i\). Call this \(d\). At a branch over a center let \(h\) be the minimum of the orders of \(Y-1,X_i-c_{ji}-\log Y\) divided by the corresponding \(v_i\). The key inequality is \(d\ge(1+\sigma)\sum h\).

If it fails, the full volume inequality supplies a nonzero polynomial of degree budget \(N\) with contact weight at least \((1+3\sigma)N\). In the commuting frame \(Y\partial_Y+\sum\partial_{X_i},\partial_{X_i}\), derivatives of cost at most \(\sigma N\) retain more zeros than poles, hence vanish on the curve. Split that derivative budget into \(m+2\) increments. Along a nested chain containing the curve some component persists for an increment. [The two-basis bound](normal-basis-cost.md) forces the largest nontangent transverse index to occur in every frame normal basis. Thus \(dX_i=dY/Y\) along the component. A nonconstant \(Y\) on a curve slice would give a nonzero logarithmic residue, impossible for an exact differential. If all transverse directions are tangent, properness directly forces \(dY=0\).

Now repeat in \(Y=1\) using the other volume inequality. Either the univariate case is immediate or the normal basis is unique, so some coordinate is constant and at most one center occurs. Any varying coordinate gives \(d\ge\sum h/\theta\), a contradiction. This explains the two different slack conditions.

Choose \(R\) with \(R/w_i,R/v_i\) positive integers. Embed using all monomials of weight at most \(R\). Truncate logarithms only above the corresponding \(v_i\), so the induced changes and their inverses preserve the jet filtration. Blow up the ordinary ideal of pure powers \(z_i^{R/v_i}\) in these local coordinates at all centers. The curve inequality says the pulled-back hyperplane class minus \((1+\sigma)\) times the exceptional divisor is nef. Combining with a large ample multiple of the hyperplane class minus that divisor gives ampleness at coefficient one. CITED eventual Rees pushdown and Serre vanishing give interpolation modulo the ordinary \(n\)-th power. Its inclusion in the weight-\(\ge nR\) ideal gives the required smaller quotient.

## Limits

Only the weights' thresholds are independent of the centers. There is no estimate for a right inverse. Distinct points alone need not separate each coordinate. The argument uses a common first coordinate equal to one. In the single-center case \(w_0=v_0\), decreasing total transverse degree gives an independent triangular check using \((Y-1)^s\prod(X_i-c_i)^{\beta_i}\).

## Tried on

- Yang–Mills (2026-12-26, ARGUED, no direct use). Estimate the norm of the smallest lift across growing cutoffs first. Algebraic surjectivity supplies no uniform pressure estimate.
- Irrationality exponent of \(\log 2\) (2026-12-26, ARGUED, open). Test centers with first coordinates \(2^j\). The residue argument alone does not supply the required new interpolation theorem or denominator budget.
