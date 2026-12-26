---
name: Removing a rank loss by power maps
does: Amplify sections by independent monomials to bound their count linearly in sheaf rank.
use_when: A splitting estimate puts the rank inside a high power and finite self-maps preserve semistability.
kind: counting
field: Algebraic geometry
status: proved
checked: CHECKED by Codex for independence and a smaller twist yielding constant one
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-indices-for-semi-log-canonical-log-Calabi-Yau-pairs-October-5-2026/build/sections/rank-count.tex#L177-L244 (counting sections without a rank loss)
found: 2026-12-26
---

## Statement

**PROVED.** Let \(\mathcal G\) be a torsion-free slope-semistable sheaf of rank \(u>0\) on \(\mathbb P^b_{\mathbb C}\), \(b\ge1\), with slope \(\mu\) for \(\mathcal O(1)\). For \(\mu<0\), \(h^0=0\). For \(\mu\ge0\) the paper obtains
\(h^0(\mathcal G)\le u(\mu+b)^b/b!\).
**CHECKED variant.** One also has \(h^0(\mathcal G)\le u(1+\mu)^b\). Take the smaller bound.

## Why it works

**PROVED.** A general linear flag bounds \(h^0\) by \(u\binom{a+b}b\) when the largest general-line splitting degree \(a\ge0\), and by zero otherwise. The CITED Grauert–Mülich–Spindler estimate gives \(a\le\mu+u\). Pull back by \([x_i]\mapsto[x_i^t]\), finite flat and separable, preserving semistability (CITED). Twisting by \(b(t-1)\) lets every exponent tuple \(0\le e_i<t,\ i=1,\ldots,b\) multiply a pulled section, using \(x_0\) to homogenize. On \(x_0\ne0\) these monomials form a basis over the field of the \(t\)-th powers of the coordinates. Any complex relation separates by tuple and descends to relations among the original sections. This multiplies the lower bound by \(t^b\). The upper bound uses \(a_t\le t\mu+b(t-1)+u\). Divide by \(t^b\) and take \(t\to\infty\) with the sheaf fixed.

**CHECKED.** Twist instead by \(t-1\). Keep just \(\sum e_i\le t-1\), still independent. Then
\[
 \binom{t-1+b}{b}h^0(\mathcal G)
 \le u\binom{\lfloor t\mu+t-1+u\rfloor+b}{b}.
\]
The leading coefficients give the variant. It is sharp at \(\mu=0\) on a trivial bundle and in dimension one for sums of the same line bundle.

## Limits

**CHECKED.** Negative slope excludes a nonzero map from the structure sheaf by semistability. The line estimate alone would cost order \(u^{b+1}\) at bounded slope. Taking a limit in \(t\) before varying the sheaf is essential. I did not reprove either cited semistability input.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No direct use. A cover amplifying section counts freely has no demonstrated analogue amplifying Wilson weights with a smaller boundary cost.
- **PROVED · Semi-log-canonical index problem (2026-12-26).** After finite projection to projective space, summing over slope factors costs only their total rank. The vertical jet saving then survives the horizontal section count.
