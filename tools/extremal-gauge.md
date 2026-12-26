---
name: Extremal section localization with a fixed slope
does: A vanishing sublevel mass excludes positive Lelong numbers for a nef klt adjoint.
use_when: A quadratic correction must improve a quasi-norm whose exponent tends to zero.
kind: bound
field: Complex geometry
status: proved
checked: CHECKED by Codex for the density conversion, tail normalization and sign of exceptional terms
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Minimal-metrics-and-interior-injectivity-for-nef-adjoints-September-27-2026/build/sections/introduction.tex#L29-L50 (metric theorem) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Minimal-metrics-and-interior-injectivity-for-nef-adjoints-September-27-2026/build/sections/adjoint-metrics.tex#L85-L218 (extremizers) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Minimal-metrics-and-interior-injectivity-for-nef-adjoints-September-27-2026/build/sections/adjoint-metrics.tex#L219-L480 (localization and contradiction)
found: 2026-12-26
---

## Statement

**PROVED.** For a connected normal complex projective klt pair \((H,\Theta)\) with \(\Theta\) effective rational and \(D=K_H+\Theta\) nef and \(\mathbb Q\)-Cartier, let \(\pi:V\to H\) be any projective log resolution. A semipositive Hermitian weight \(\phi\) of minimal singularities on \(N=\pi^*D\) exists and every such weight has zero Lelong number everywhere. Minimal means that every semipositive competitor is at most \(\phi\) plus a constant. In particular all positive multiples have trivial multiplier ideal (CITED, Skoda).

## Why it works

**PROVED.** Write \(N=K_V+B\) with crossing coefficients below 1, \(b=[B]\) the log squared divisor weight. Fix a smooth semipositive weight \(a\) on \(A=\pi^*((n+1)H_0)\) for \(H_0\) very ample and \(n=\dim V\). Regularity and klt vanishing (CITED) make \(mN+A\) free whenever \(mD\) is Cartier. Maximize evaluation at a suspected pole \(p\) subject to
\(Q_m(s)=\int |s|^{2/m}e^{-a/m-b}=1\).
Write \(\tau=m^{-1}\log|s|^2,\ g=\phi+a/m-\tau,\ P=e^{\tau-a/m-b}\).
Along a subsequence \(\tau-a/m\) converges a.e. to a semipositive weight. Indeed sup-normalize, use quasi-psh compactness, then recover the discarded constant as minus the log of the normalized integral, whose limit is finite and positive by domination. Minimality now gives a **fixed** \(R\) with \(\varepsilon_m=\int_{g<-R}P\to0\).

Cut \(s\) off to this tail. Off its divisor and the boundary, solve the resulting \(\bar\partial\) error with weight \(S+f(g)\), where \(S=(m-1)\tau+a/m+b\). Use convex increasing \(f\) with positive second derivative across the cutoff, a large constant left slope \(c\) making \(e^{-c\phi-b}\) nonintegrable at \(p\), and fixed maximum slope \(d\). The inverse curvature cancels the differentiated cutoff. The corrected section \(w\) satisfies
\(\int |w|^2e^{-G}\le C\varepsilon_m,\ G=S+d g_+\).
For \(m>1+d\) it extends by ordinary square integrability off \(B^-\), then by normality downstairs since \(B^-\) is exceptional. Nonintegrability forces \(w(p)=s(p)\).

**CHECKED.** The second Hölder factor raised to power \(m-1\) costs only \((1+\int e^{\phi-b})^d\). In fact \(e^{(G-a-mb)/(m-1)}=P^{1-\eta}\max(P,e^{\phi-b})^\eta\), \(\eta=d/(m-1)\). Thus \(Q_m(w)^m\le C\varepsilon_m(1+\int e^{\phi-b})^d<1\). Rescaling improves evaluation at any rate of tail decay.

## Limits

**CHECKED.** Negative boundary coefficients weaken the pole test. In a cone with crossing coordinates comparable to the radius one needs \(c\alpha+\sum\beta_j\ge n\) for \(\phi\le\alpha\log|z|^2+O(1)\) and coefficients \(\beta_j\). Nefness alone gives neither this adjoint density nor the descent. I did not independently prove the singular weighted solution theorem or the cited compactness result.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** Test only the fixed-slope conversion on a common reference law after removing the bulk free energy. Kill it if the analogue of \(\int e^{\phi-b}\) grows with the cutoff or the correction cannot preserve the measured value. Open as a comparison device. There is no Wilson section extremizer here.
- **PROVED · Abundance (2026-12-26).** Used in 034.06 to remove multiplier ideals before counting twisted forms. Zero Lelong numbers alone give no untwisted section.
