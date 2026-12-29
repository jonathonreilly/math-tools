---
name: Two-step nilpotence from fibre weights
does: An exact fibre sequence and incompatible mixed Hodge weights force the canonical unipotent tower to stop at class two.
use_when: The geometric fibre maps onto the commutator up to torsion but the fibre itself can have a very large group.
kind: algebraic
field: Mixed Hodge theory and fundamental groups
status: proved
checked: CHECKED by Codex for the torsion argument, strict weight bounds and stabilization.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Two-step-monodromy-of-special-quasi-projective-varieties-September-24-2026/build/sections/mhs.tex#L10-L221 (§2, canonical quotients and centrality) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Two-step-monodromy-of-special-quasi-projective-varieties-September-24-2026/build/sections/linear.tex#L1-L60 (§3, linear images) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Two-step-monodromy-of-special-quasi-projective-varieties-September-24-2026/build/sections/ordinary.tex#L1-L43 (§8, kernel obstruction)
found: 2026-12-26
---

## Statement

**PROVED.** Let \(V\) be connected smooth complex quasi-projective. Its algebraic quasi-Albanese map \(a:V\to A\) to the universal semiabelian target is dominant with smooth connected general fibre \(F\). Suppose the ordinary sequence
\[
 \pi_1(F)\longrightarrow\Gamma=\pi_1(V)\longrightarrow\pi_1(A)\longrightarrow1
\]
is exact. Then the rational unipotent completion is finite dimensional of class at most two, as is every complex unipotent image in the sense of nilpotence class. If \(H_1(F,\mathbb Q)\) is pure of weight \(-1\), the completion is abelian.

## Why it works

**CITED.** The quasi-Albanese induces the torsion-free integral abelianization. Hain's pointed mixed Hodge structures apply to canonical nilpotent Lie quotients, and \(H_1\) of a smooth quasi-projective variety has only weights \(-1,-2\).

**CHECKED.** In each canonical quotient \(U=\exp\mathfrak g\) the fibre image has closure \([U,U]\). Indeed it contains the dense group's commutators and maps to torsion in a vector group, hence to zero there. Write \(\mathfrak k=[\mathfrak g,\mathfrak g]\). The lower central graded terms are quotients of tensor powers of \(H_1(V)\), so \(\gamma_r\mathfrak g\) has weights at most \(-r\) by finite descent. Strictness gives \(\mathfrak k_{\rm ab}\) weights at most \(-2\) and also at least \(-2\) as a quotient of \(H_1(F)\). Thus \(\mathfrak g\otimes\mathfrak k\to\mathfrak k_{\rm ab}\) vanishes. Now
\(\gamma_3\subset[\mathfrak k,\mathfrak k]\subset\gamma_4\).
Equality propagates and nilpotence kills the common term. Take the separated limit. Pure weight \(-1\) on the fibre forces even \(\mathfrak k_{\rm ab}=0\).

## Limits

**CITED.** For a special open variety, the paper uses results of Cadorel–Deng–Yamanoi for exactness, stability under finite étale covers and splitting of connected linear closure into unipotent and torus factors. Reapply the argument to the cover belonging to that connected component. I did not verify those inputs or the mixed Hodge construction. An arbitrary representation quotient need not carry the functorial filtrations. The completion can have a kernel.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No use seen. Nontrivial compact unitary monodromy need not be unipotent, and no such weights on transfer states are supplied.
- **ARGUED · Virtual two-step conjecture for special open varieties (2026-12-26).** Test injectivity on a torsion-free finite-index subgroup. A nontrivial subgroup invisible in every nilpotent quotient defeats this implication. Open for the full group.
