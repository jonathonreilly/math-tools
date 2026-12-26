---
name: Counting exceptional polynomial images once across all patches
does: Bound the combined integer image of a varying family with fixed critical values and a fixed field of parameters.
use_when: A local count would pay for the same low-degree exceptional curves separately in every box.
kind: rigidity
field: Diophantine geometry
status: proved
checked: CHECKED by reader for the tangent calculation, denominators and dimension of the rational-value locus, including the degree extension.
source: §8 global quintic discard https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Squarefree-values-of-quartics-and-power-free-values-of-polynomials-September-24-2026/manuscript.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Squarefree-values-of-quartics-and-power-free-values-of-polynomials-September-24-2026/build/sections/08-quartic-geometry.tex#L211-L340
found: 2026-12-26
---

## Statement

PROVED · The paper uses \(d=5\) and the four ordered roots of the quartic as critical values. CHECKED · The same proof works for fixed \(d\ge3\), number field \(L\) and fixed values \(\theta_1,\ldots,\theta_{d-1}\in L\). Range over **all** degree-\(d\) polynomials \(N\in L[s]\) with \(d-1\) distinct critical points \(\tau_i\in L\) labeled so \(N(\tau_i)=\theta_i\). For \(X\ge1\),
\[
 \left|\mathbb Z\cap[-2X,2X]\cap\bigcup_N N(L)\right|
 \ll_{L,d,\theta} X^{1/d}.
\]
There is no height bound on coefficients of the original polynomials.

## Why it works

CHECKED · Precompose with \(\tau_1+(\tau_2-\tau_1)t\). In the finite-type locus of normalized polynomials \(\Phi\) and critical points \(z_i\) with \(z_1=0,z_2=1\), a first variation \(Q\) vanishes at every \(z_i\). Thus \(Q=A\Phi'\) with \(\deg A\le1\). Varying \(\Phi'(z_i)=0\) gives \(\Phi''(z_i)(A(z_i)+\dot z_i)=0\). Simplicity and the two fixed points force \(A=0\), then all variations vanish. The locus is zero dimensional and finite.

PROVED · For each fixed \(\Phi\) clear denominators by \(c\in\mathbb Z_{>0}\) and let \(a\) be the leading coefficient of \(c\Phi\). Multiplication of \(c\Phi(z)=cn\) by \(a^{d-1}\) gives a monic integral equation for \(az\). Thus \(z\) lies in the fixed fractional lattice \(a^{-1}\mathcal O_L\). Each embedding bounds its size by \(O(X^{1/d})\), hence so are its integral basis coordinates. The condition \(\Phi(z)\in\mathbb Q\) cuts these coordinates to a curve. Over \(\mathbb C\) the equations are \(\sigma(\Phi)(w_\sigma)=v\) with independent \(w_\sigma\) and one common \(v\). Monicity after rescaling gives a finite algebra over \(\mathbb C[v]\). Slice each curve component along a nonconstant lattice coordinate and use Bézout in each fiber.

## Limits

CHECKED · Counting the entire lattice would lose the field degree in the exponent. Varying \(L\) without control breaks the uniform lattice step. Merging critical points invalidates the simple-root derivative argument. The result counts values, not representations.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no use seen. Exceptional gauge orbits are not polynomial images of this form.
- Squarefree values in higher degrees (2026-12-26) · ARGUED, untested. First check whether all finite critical points in the limiting polynomial cases are accounted for in a single field. An unconstrained critical value leaves a deformation parameter.
