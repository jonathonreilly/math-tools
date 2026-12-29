---
name: Recovering the zero term of a polarized character count
does: A signed point in the affine slice forces the missing coordinate faces to cancel the Ehrhart constant.
use_when: A localization sum has strict and weak inequalities and polynomiality at positive multiples leaves the zero exponent uncertain.
kind: counting
field: Equivariant complex geometry
status: proved
checked: CHECKED by Codex for the retraction, both endpoint cases and the linearization counterexample
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Invariant-anticanonical-indices-and-conversion-of-twisted-differentials-September-26-2026/build/source/sections/index.tex#L38-L137 (§ on weighted counts and deleted faces) | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Invariant-anticanonical-indices-and-conversion-of-twisted-differentials-September-26-2026/build/source/sections/index.tex#L202-L326 (§ on localization)
found: 2026-12-26
---

## Statement

**PROVED.** Let integral columns $\alpha_i$ be strictly positive under one functional. Set $u_i=-1$ for $i\in I$, $+1$ otherwise. For a polynomial $W$, sum $W(b,m)$ over nonnegative integral $b$ with $\sum\alpha_i b_i=m\sum\alpha_i u_i$ and $b_i>0$ on $I$. On multiples of a common vertex denominator the positive-$m$ sum is a polynomial with value at zero equal to the actual sum there, namely $W(0,0)$ if $I=\varnothing$ and zero otherwise.

For a holomorphic compact real torus action on a compact complex manifold $F$, the index $\sum_q(-1)^q\dim H^q(F,(-K_F)^m)^T$ for the differential linearization agrees with a rational polynomial on all nonnegative multiples of some positive integer. No positivity on $-K_F$ is needed.

## Why it works

**PROVED.** The equivariant Dolbeault formula (**CITED**) has normal tangent weights $\nu_i$ and fiber weight $\sum\nu_i$. Polarize using a generic integral direction. Put $\alpha_i=\nu_i$ for positive pairing, $-\nu_i$ otherwise. The positive group is exactly $I$, since the corresponding geometric series starts at one. Chern-degree truncation gives polynomial weights.

**CHECKED.** For nonempty closed slice $D$ at $m=1$ and nonempty $I$, put $t=\max_{i\in I}(1+x_i)^{-1}$. Then $u+t(x-u)$ has every coordinate nonnegative, stays in the affine slice and hits at least one of the deleted faces. It fixes their union. Straight interpolation retracts $D$ onto that union. In inclusion–exclusion each nonempty closed face contributes constant $W(0,0)$ by weighted Ehrhart theory. The signed multiplier is $1-1=0$. An empty slice contributes zero. With no deleted faces $u$ is feasible. At zero the common positive functional forces $b=0$.

## Limits

The affine witness is essential. Twisting a point's natural line by a nontrivial character gives index one at zero and zero at every positive exponent. The result concerns alternating multiplicity, so an additional argument is needed to get sections. I did not recheck equivariant localization.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED.** A finite weight count may fit a truncated tensor product, but Wilson weights are not polynomial on a dilation progression. Even a correct count misses the energy distribution. No direct gap use.
