---
name: One incidence curve for arbitrarily many power tests
does: Turn splitting on almost all divisors of bounded degree into simultaneous descent over one curve field.
use_when: Different tests have different exceptional sets and a norm can annihilate the information sought.
kind: local-to-global
field: Birational geometry
status: proved
checked: CHECKED by Codex for the fixed-curve quantifiers, compositum equality and descent without a norm. Hilbert boundedness and spreading are cited inputs.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Reconstruction-of-Function-Fields-from-Mod-ell-Milnor-K-Theory-October-5-2026/mod-ell-bogomolov-pop.pdf (§5 incidence and exact descent. Arbitrary prime-to-characteristic powers in Bogomolov–Pop §6 https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Bogomolov-Pop-reconstruction-theorem-September-23-2026/build/curve-recovery.tex#L95-L249) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Reconstruction-of-Function-Fields-from-Mod-ell-Milnor-K-Theory-October-5-2026/build/sections/05-curve-fields.tex#L108-L375
found: 2026-12-26
---

## Statement

**PROVED** Let \(X\) be normal, integral, projective of dimension \(d\ge2\) over algebraically closed \(l\), with fixed embedding and \(L=l(X)\). Let \(\mathcal S\) be infinitely many distinct prime divisors of bounded degree. Take any collection of pairs \(g\in L^\times,\ q\ge1\) prime to the characteristic. Suppose for each pair separately that off finitely many \(D\in\mathcal S\),
\[
 \operatorname{ord}_D(g)=0,\qquad g|_D\in l(D)^{\times q}.
\]
One finite extension \(M/L\) contains a function field \(P_0/l\) of transcendence degree one, with \(M=LP_0\), \(M/P_0\) regular and \(g\in(M\overline{P_0})^{\times q}\) for every pair. The class in \(M^\times/M^{\times q}\) comes from a unique class over \(P_0\). The finite-coefficient paper uses fixed prime \(q=\ell\). The companion treats all \(q\), and the compositum identity follows from the same incidence embedding.

## Why it works

**CITED** Bounded degrees give finitely many Hilbert polynomials. Take a positive-dimensional irreducible component of the closure of the tested points, shrink to an integral base \(T\) with flat geometrically integral divisor fibres \(Z\subset X\times T\), and choose one integral locally closed curve \(T'\subset T\) now. Its incidence \(Z'\) dominates \(X\) since a proper closed subset contains only finitely many distinct divisors. Dimension gives finiteness of \(l(Z')/L\), and the two coordinate projections generate \(M=l(Z')=L\,l(T')\).

For each test work on the relative smooth locus where \(g\) is a unit. The finite étale root cover has \(q\) components on dense tested fibres. **CITED** Generic constancy of geometric component count gives geometric generic splitting. Descend that splitting to a finite extension of \(l(T)\) and normalize \(T\) in it. The smooth pullback is normal and integral. Its generically split finite étale cover splits everywhere by finite birationality of each component. Finite surjectivity then lets one specialize above the generic point of the already chosen \(T'\).

**CHECKED** For a regular extension \(M/P_0\), choose a root \(r\) over a finite Galois constant extension. Its ratios \(\sigma r/r\in\mu_q\) descend by Hilbert 90 to those of a constant \(b\). Thus \(r/b\in M,\ b^q\in P_0\). Relative algebraic closedness gives uniqueness. This argument also applies directly to \(L/P\) regular whenever \(P\subset P_0\) is a curve field in \(L\) with \(P_0/P\) finite, since \(M\overline{P_0}=L\overline P\).

## Limits

A different dense open for each test can miss \(T'\) entirely. The normalized cover is what permits a single test curve. Finding \(P\) downstairs needs further input. The finite-coefficient paper forces stability of a curve field under conjugation via infinite-dimensional intersection. A norm across degree divisible by \(\ell\) would return zero on pulled-back classes modulo \(\ell\).

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no direct use. Generic splitting extends here by normality and finite étaleness. A real spectral bound valid off a different exceptional set for every cutoff has neither extension property.
