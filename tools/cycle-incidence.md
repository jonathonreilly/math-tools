---
name: Recognizing fibrations by divisor incidence
does: Produces a countable list of global maps that detects semiample positive parts on very general fibers.
use_when: A flat twist exists on each fiber but cannot be chosen globally before the fiber is fixed.
kind: local-to-global
field: Compact Kähler geometry
status: proved
checked: Reader checked constancy of supports after removing the fixed part and why integral multiplicities suffice. Compactness and analytic flattening are imported.
source: §6, divisor incidence and detection https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Numerical-semiampleness-of-nef-adjoint-classes-on-compact-Kahler-manifolds-October-6-2026/numerical-generalized-abundance.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Numerical-semiampleness-of-nef-adjoint-classes-on-compact-Kahler-manifolds-October-6-2026/build/sections/06-cycles.tex#L82-L320)
found: 2026-12-26
---

## Statement

PROVED · Let \(h:X\to W\) be a surjective holomorphic map with connected fibers between smooth connected compact Kähler manifolds, \(\dim W<\dim X\), and \(A\) a rational line bundle on \(X\). There is a countable list
\[
X\xleftarrow{p_i}X_i\xrightarrow{f_i}Z_i\xrightarrow{k_i}W,\qquad k_i f_i=h p_i
\]
with \(p_i\) modifications, \(f_i\) fibrations with connected fibers, \(X_i,Z_i\) smooth compact Kähler. Outside a fixed countable union of proper analytic subsets take any smooth \(F=X_w\). Suppose on a smooth compact Kähler modification \(\rho:\widehat F\to F\) one has equality of real Chern classes
\(\rho^*(A|_F)\equiv P+R\), with \(P\) semiample rational and \(R\) the rational divisorial negative part (the minimal forced multiplicities under arbitrarily small Kähler perturbations). If \(P\) defines a positive-dimensional base, its connected-fiber map agrees birationally with some \(f_i\) over \(w\).

## Why it works

PROVED · For each divisible \(m\) and each dominating component of the relative divisor space of class \(mc_1(A)\), resolve its parameter space \(S\). Send \(x\) to \(h(x)\) together with the cycles in \(S\) parametrizing divisors containing \(x\), using the dominating incidence components. Resolve the graph and take Stein factorization. CITED · Compact cycle components, their countability and analytic flattening make these choices possible before choosing \(w\).

CHECKED · On \(\widehat F\) every divisor of that class contains \(mR\). Its remainder either contains a general smooth fiber of the semiample map or misses it, since an effective nonzero restriction would have positive Kähler mass despite zero class. Thus away from the fixed locus the incidence support is constant. Pure dimension leaves only integer multiplicities on finitely many components. A holomorphic map on the connected open fiber with countable image is constant. Conversely hyperplanes on the semiample base plus \(mR\) separate different general fibers. They belong to one component by irreducibility, after allowing a flat twist on \(F\).

## Limits

ARGUED · A merely effective remainder need not be fixed in every representative. The list detects maps, without extending an arbitrary fiberwise flat line. The paper chooses one global representative per eligible map separately.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. Continuous weights on a fixed support can vary freely, so equal supports do not identify a vacuum phase.
- Generalized abundance (2026-12-26) · ARGUED, untested beyond this setting. First check that a fiberwise positive part is semiample and the entire negative part is forced.
