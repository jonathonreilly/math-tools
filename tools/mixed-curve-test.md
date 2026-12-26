---
name: Mixed curve test for independent maps
does: A moving curve kills a semiample divisor and exceptional errors while detecting a larger base.
use_when: A numerical comparison lives on a common resolution and the two maps need not factor.
kind: comparison
field: Birational geometry
status: proved
checked: CHECKED by Codex via differential forms on the resolution including the constant-map case
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Schnell-fiber-spaces-and-good-canonical-models-September-24-2026/build/sections/02-geometric-argument.tex#L83-L188 (mixed intersection lemma and proof) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Schnell-fiber-spaces-and-good-canonical-models-September-24-2026/build/sections/02-geometric-argument.tex#L189-L278 (canonical application)
found: 2026-12-26
---

## Statement

**PROVED.** Let \(q:W\to V\) be a birational morphism from a smooth complex projective \(d\)-fold to a normal projective variety. Take a globally generated Cartier divisor \(D\) on \(V\), with map \(g\) of image dimension \(k\), and very ample \(A\) on \(V\). Let \(h:W\to Y\) surject onto a smooth projective variety of dimension \(>k\), with \(H\) ample Cartier on \(Y\). Then
\[
 C=(q^*D)^k(q^*A)^{d-k-1}
\]
pairs nonnegatively with every pseudo-effective real divisor, vanishes against \(q^*D\) and every \(q\)-exceptional rational divisor, and has \(C\cdot h^*H>0\). Thus \(a q^*D+E-h^*H\) cannot be pseudo-effective for any real \(a\) and exceptional \(E\) as above.

## Why it works

**PROVED.** All factors come from the target of the birational map. Push an exceptional divisor down first. Its cycle is zero. One more \(D\) misses the image by dimension. Cutting effective divisors by free systems and passing to limits gives the weak sign. For the strict sign, at a general point take \(k\) independent cotangent directions from \(gq\), one new direction from \(h\), then complete with \(A\). This gives a transverse point persisting under general perturbation.

**CHECKED.** Alternatively use pullbacks of Fubini–Study forms, dividing the form for a very ample multiple of \(H\) by that multiple. All are semipositive. On the common full-rank open set the \(A\)-form is positive definite and the rank-\(k\) form leaves a kernel on which the \(H\)-form has positive trace since its rank exceeds \(k\). Their indicated top wedge is strictly positive there. This includes \(k=0\).

## Limits

**CHECKED.** Equal dimensions can fail with \(h=gq\) and \(H\) the hyperplane class on a smooth image. An ample filler upstairs can lose exceptional cancellation. **CITED** in the application is the existence of a good model from 034.04. Its effective error gives an injection on sections, while exceptionality supplies the numerical equality. The lemma needs no such existence theorem. I did not check that external model construction here.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No direct use. A linear functional cancelling bulk terms is already available. No semipositive cone and strict rank excess for the Wilson remainder are supplied.
- **PROVED · Schnell's fibre-space problem (2026-12-26).** Worked assuming a good model. Set \(h=fp\) on a common resolution and \(D=rK_V\) free. The comparison with \(p^*K_X\) forces \(k\ge\dim Y\). Geometric generic fibre of Kodaira dimension zero gives the reverse bound by restricting section ratios.
