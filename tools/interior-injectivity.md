---
name: Interior injectivity across integral boundary jumps
does: Control at two metric endpoints lifts sections from a possibly nonreduced intermediate divisor.
use_when: Rounding a moving boundary changes the bundle and the image of a harmonic form is only approximately harmonic.
kind: local-to-global
field: Complex geometry
status: proved
checked: CHECKED by Codex for the curvature coefficient, splitting estimate and failure at the endpoint
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Minimal-metrics-and-interior-injectivity-for-nef-adjoints-September-27-2026/build/sections/introduction.tex#L72-L110 (interior theorem) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Minimal-metrics-and-interior-injectivity-for-nef-adjoints-September-27-2026/build/sections/interior-injectivity.tex#L79-L154 (weights) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Minimal-metrics-and-interior-injectivity-for-nef-adjoints-September-27-2026/build/sections/interior-injectivity.tex#L219-L588 (uniform primitives and comparison)
found: 2026-12-26
---

## Statement

**PROVED.** On a smooth projective complex variety \(V\) let \(L\) be integral and \(0\le C_0\le C_2\) rational divisors with simple normal crossing union. Each actual rational bundle \(L-C_i\), \(i=0,2\), must admit a semipositive singular Hermitian metric with all Lelong numbers zero. For rational \(0<\lambda<1\) put \(C_1=(1-\lambda)C_0+\lambda C_2\), \(L_i=L-\lfloor C_i\rfloor\). Then
\[
 H^1(V,K_V+L_1)\longrightarrow H^1(V,K_V+L_0)
\]
is injective. Equivalently restriction of sections of \(K_V+L_0\) onto the full scheme \(E=\lfloor C_1\rfloor-\lfloor C_0\rfloor\) is onto.

## Why it works

**PROVED.** Regularize the endpoint weights with curvature loss \(\epsilon\to0\) and uniform local exponential integrals at every fixed exponent (CITED, Demailly and Skoda). Add the corresponding divisor weights to get \(P_0,P_2\) on \(L\). Replace \(P_0\) by \(\log(e^{P_0}+e^{P_2})\) **before** interpolating to \(P_1\). Subtract the floors to metrize \(L_i\). Off the divisor multiplication \(s\) by its equation has squared norm \(e^{P_1-P_0}\le1\). For a complete Kähler metric \(\omega_c\) dominating the original with bounded local potentials, the positive curvature commutators in degree \((n,1)\) satisfy \(A_1\ge(1-\lambda)A_0\) after adding \(\epsilon\omega_c\). Bochner and holomorphic commutation with \(D'^*\) give
\(\|\bar\partial^*su\|^2\le \epsilon\|u\|^2/(1-\lambda)\)
for the reduced harmonic representative \(u\).

For a kernel class one still needs a primitive with bounded norm. Solve locally on a fixed cover after adding bounded potentials. Holomorphic differences extend by ordinary square integrability, with bounds on each compact overlap. Their Čech coboundary space is closed since it equals the kernel of the ordinary class map (subtract a global smooth primitive from a partition-of-unity splitting). Open mapping for that **fixed** coboundary operator controls the one seminorm of suprema on smaller balls by finitely many overlap seminorms. The corrections are uniformly square integrable because fractional coefficients are below one. This yields \(\bar\partial v=su,\ \|v\|\le C\|su\|\). Pair with the adjoint, then take a weak limit in a fixed smooth line metric. Away from \(E\) and the deleted support the limit vanishes. The continuous ordinary class map kills closures of exact forms and retains the original class, so it is zero.

## Limits

**CHECKED.** The factor is the reciprocal of the coefficient of \(P_0\), and the cover argument needs no continuous linear right inverse. At \(\lambda=1\) take \(V=\mathbb P^1,\ L=C_2=\) one point, \(C_0=0\). Both endpoints are smooth semipositive but \(H^1(\mathcal O(-2))\to H^1(\mathcal O(-1))\) kills a dimension. I did not rederive the complete metric construction or analytic regularization.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** A possible test for a local-to-global estimate is whether the same finite overlap operator works at every cutoff. If its inverse cost grows, the small-adjoint argument loses uniformity. No such operator identified. A per-cutoff open mapping theorem is insufficient.
- **ARGUED · Log abundance (2026-12-26).** Try lifting from thickened floors by fitting the needed multiplicities strictly between two controlled endpoints. The example rules out just taking the limiting endpoint.
