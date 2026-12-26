---
name: Rare-site control under a transmission bias
does: Retain exponential path estimates after weighting the environment by a fractional response.
use_when: One-site Schur numerators are affine on a plateau and share a single scalar denominator.
kind: concentration
field: Random operators and percolation
status: proved
checked: Proved the one-site extension to exponents below one half and checked the endpoint failure (Codex, by hand)
source: OpenAI 261 [§10, one-site estimates under tilt and barrier argument](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Pure-Point-Spectrum-for-the-Two-Dimensional-Anderson-Model-at-Every-Positive-Disorder-September-23-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED in the paper's range $0<s<1/16$. CHECKED one-site inequality for $0<s<1/2$. Let $v$ be uniform on $[-h,h]$, $h>0$, $a:[-h,h]\to[0,1]$ measurable, equal to one on $[-h/2,h/2]$, $0\le\tau\le1,\ \Im w\ge0$. For fixed compatible Hilbert vectors set

$$
 b(v)=v-i\tau a(v)-w,\qquad W(v)=
 \|(A+D/b(v),\,D'\sqrt{a(v)}/b(v))\|^s.
$$

Then $(\mathbb E W^2)^{1/2}\le K_{h,s}\mathbb EW$, uniformly in all the coefficients. In a finite product law suppose a common nonnegative bias $W$ of finite positive mean has this form conditionally at each tested site. Under $d\nu=W\,dP/\mathbb EW$, bad events depending each on its own distinct site with probabilities at most $p$ occur jointly with probability at most $(K_{h,s}\sqrt p)^k$ for $k$ such sites.

## Why it works

CHECKED. Put the pair over its common denominator. On the plateau the numerator is $(vA+B,D')$ with $B=D-(i\tau+w)A$. If its maximum norm is $M$, then $\|A\|\le2M/h,\ \|(B,D')\|\le M$. The full numerator is bounded by $C_hM$ and on a plateau interval of length $h/4$ adjacent to a maximizing endpoint it is at least $M/2$. Use $|b|\le C_h(1+|w|)$ for the lower mean. For the upper second moment integrate $|v-\Re w|^{-2s}$ for bounded $w$, and use $|w|-h-1$ for large $w$.

CHECKED. Conditional Cauchy–Schwarz bounds one bad event under $\nu$, uniformly in all remaining variables. Iterate by taking conditional expectations. For paths of length $n$ with at least $\alpha n$ distinct bad sites, a path count at most $C^n$ and a subset count at most $2^{n+1}$ give exponential decay when $2C(K\sqrt p)^\alpha<1$.

## Limits

CHECKED. A scalar $W=|v|^{-s}$ has infinite second moment at $s=1/2$. The scalar extension does not extend the full localization result. I did not verify all mask uniformities.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, open and worth testing. After biasing by a boundary response, seek a uniform conditional second-to-first moment ratio relative to the *actual* one-link Gibbs law, together with rare bad links under every exterior. Check a staple sum near zero and one of maximal magnitude as coupling increases. Divergence in either case rules out this route. No product law for Wilson links is assumed.
- Localization for two-dimensional Bernoulli disorder (2026-12-22). CHECKED diagnostic. On a fair two-point space any nonnegative bias has second-to-first norm ratio at most $\sqrt{2}$. For a one-atom bad event the resulting probability bound equals one. One needs genuinely rare block events and a block estimate stable under the tilt.
