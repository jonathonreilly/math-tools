---
name: Prescribing two separate bands with shifted carries
does: Construct nonnegative integer profiles with prescribed opposite slots and Mellin cancellation at specified character zeros.
use_when: A large positive background must be inserted without paying its full quadratic spectral cost.
kind: construction
field: Arakelov geometry and harmonic analysis
status: proved
checked: Codex verified the first jumps, the principal correction and character Mellin factors. The infinite zero sum estimates were not checked.
source: "[Null profiles](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Absolute-spectral-height-inequalities-on-the-projective-line-December-14-2026/build/main.tex#L14527-L14599) · [Extension of orders](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Absolute-spectral-height-inequalities-on-the-projective-line-December-14-2026/build/main.tex#L14626-L14667) · [Mellin factors](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Absolute-spectral-height-inequalities-on-the-projective-line-December-14-2026/build/main.tex#L14987-L15025)"
found: 2026-12-26
---

## Statement

PROVED. Let $M$ be an odd prime, $h\in(\mathbb Z/M)^\times$, $0<u_-<u_+<(M-1)u_-$. Prescribe nonnegative integral step functions on $[u_-,u_+)$ in slots $h,-h$, with $N$ common intervals. They extend additively and monotonically to all unit slots and $u>0$ by at most $2N$ times the maximum prescribed height in binary carries. Each vanishes below $u_-$ and on the selected pair in $[u_+,(M-1)u_-)$. For a carry use
$$d_k(u)=\lfloor(U+V)u+\{ck/M\}\rfloor-\lfloor Uu+\{ck/M\}\rfloor-\lfloor Vu\rfloor.$$
For a unit $c$ and character $\chi$, let $f=(M-1)^{-1}\sum_k\chi(k)d_k$. For $\Re s>0$ by continuation,
$$s\int_0^\infty f(u)u^{-s}\frac{du}{u}=
((U+V)^s-U^s)\frac{M^s\chi((-c)^{-1})}{M-1}L(s,\chi)
-\mathbf1_{\chi=1} V^s\zeta(s).$$
Thus each component vanishes in Mellin transform at every nontrivial zero of its associated primitive function.

## Why it works

CHECKED. For the indicator of $[\ell,r)$ in slot $h$, take $ch=-1\bmod M$, $U=1/(Mr)$, $V=1/(M\ell)-U$. In slot $k$, the two shifted first jumps are $j\ell,jr$ where $j$ represents $-ck$ in $1,\ldots,M-1$. Subsequent jumps add $M$ to $j$, and $1/V>M\ell$. The opposite slot has $j=M-1$. Each carry is zero or one by floor addition. For the transform, count jumps first in $\Re s>1$. Every positive integer coprime to $M$ occurs once in the shifted sum. The unshifted floor survives only for the principal character, where $L=(1-M^{-s})\zeta$ and the pole at one cancels. Boundedness and the initial gap give continuation.

## Limits

The formula is for untruncated profiles. Cutting off at $X$ introduces tails. The paper controls their pairings using its explicit formula and zero-free regions. Exact zeros before truncation do not justify interchanging a limit with a sum. Other slots may be populated.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, untested only as a cancellation diagnostic for scale weights. Compute the transform of the actual subtraction first. Its zeros must match the carry factors, including the scalar background. A constant finite-size defect can survive while differences across scales vanish.
- Nyman–Beurling approximations (2026-12-26) · ARGUED, open for quantitative truncation. Check the norm of the tail in the target space, since the arithmetic pairing may be indefinite.
