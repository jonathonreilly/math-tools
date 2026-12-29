---
name: Recovering the full multiplier subscheme from a divisor
does: A vanishing theorem and an exceptional twist identify the structure sheaf of a multiplier subscheme on two crepant models.
use_when: A contraction must descend across a change of model and the bad locus carries nilpotents.
kind: local-to-global
field: Analytic birational geometry
status: proved
checked: CHECKED by Codex for the sheaf factorization and the local test with multiplicities.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finite-ordinary-minimal-model-programs-on-compact-Kahler-fourfolds-October-6-2026/build/sections/06-perturbation.tex#L1680-L1769 (§6, multiplier scheme on a resolution) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finite-ordinary-minimal-model-programs-on-compact-Kahler-fourfolds-October-6-2026/build/sections/06-perturbation.tex#L2338-L2388 (§6, descent to the surface base)
found: 2026-12-26
---

## Statement

**PROVED (sheaf form).** Let \(p:W\to T\) be a projective resolution of a normal complex space. Write \(\lfloor B_W\rfloor=F-P\) for an SNC real divisor, with \(F,P\) effective integral divisors sharing no component and \(P\) exceptional. Assume \(R^1p_*\mathcal O_W(P-F)=0\). Then
\[
 J=p_*\mathcal O_W(P-F)\subset\mathcal O_T,\qquad
 N=V(J),\qquad p_*\mathcal O_F=\mathcal O_T/J
\]
as algebras for the last equality. The scheme \(F\) maps by a projective contraction to \(N\). On two such resolutions with the same \(W,B_W\), both bad subschemes therefore receive contractions from the very same divisor with its multiplicities.

## Why it works

**PROVED.** Normality and exceptionality give \(p_*\mathcal O_W(P)=\mathcal O_T\). Restrict this twist to \(F\). Vanishing gives a surjection from \(\mathcal O_T\) onto \(p_*\mathcal O_F(P)\) with kernel \(J\). The map factors through \(p_*\mathcal O_F\).

**CHECKED.** Locally \(F\) has equation \(\prod x_i^{a_i}=0\). The twisting monomial uses disjoint variables, so multiplication by it in that quotient is injective even if some \(a_i>1\). The intervening injection is consequently surjective. The untwisted restriction is an algebra map, identifying its kernel and giving scheme-theoretic factorization. Properness and equality of structure sheaves give surjectivity onto \(N\) when nonempty.

**CITED.** In the paper \(K_W+B_W+M_W=p^*A\) in classes with \(M_W\) nef and effective boundary downstairs. Subtracting \(K_W+\{B_W\}\) from \(P-F\) leaves \(M_W-p^*A\), relatively nef and big for the birational map. Relative Kawamata–Viehweg vanishing supplies the hypothesis. A contraction for a pulled-back class that kills exactly its zero-degree curves is constant on the connected projective fibres. Its local coordinate functions descend by the algebra equality.

## Limits

**CHECKED.** If both divisors contain \(x=0\), multiplication by \(x\) on \(\mathcal O/(x^a)\) has kernel containing \(x^{a-1}\). Reduced supports alone also lose this information. I did not verify analytic relative vanishing or the contraction induction. This concerns crepant comparison with a common floor. The library's multiplier-descent treats formation of a new presentation on the base of a fibration.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No use seen. A null set for a positive measure does not carry the scheme or higher direct images required here.
- **ARGUED · Log abundance (2026-12-26).** Test transport of a known contraction on the non-klt subscheme through crepant changes. A different floor on the common resolution removes the shared source. Untested.
