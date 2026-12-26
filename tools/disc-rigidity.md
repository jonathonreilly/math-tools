---
name: Excluding twisted sections by a drop in endomorphism dimension
does: Use a jumping endomorphism algebra to force an infinite action on a formal disc and classify invariant sections of its period lines.
use_when: Equivariant maps remain possible by degree alone but evaluation embeds their values in a meromorphic line.
kind: rigidity
field: Formal groups and equivariant geometry
status: proved
checked: Codex checked the dimension contradiction, finite-field-extension argument and valuation test. The determinant character is a paper input.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Kervaire-Invariant-Problem-at-the-Prime-Three-September-24-2026/paper.pdf §§3.4–3.6, fixed geometry, centralizer rigidity and determinant character
found: 2026-12-22
---

## Statement

**PROVED** in the paper for weight eight. Here is the argument for any integer \(m>0\). Let a group \(\Gamma\) act by continuous \(k\)-linear automorphisms on \(A=k[[t]]\) with infinite image. Let \(w\) denote a rank-one free \(A\)-module with compatible semilinear action, and write \(w^i\) for its tensor powers, using the dual for negative powers. Suppose \(h\in w^{-m}\) is invariant and has valuation one in a basis. Let \(\chi\) be a finite-image character into \(k^\times\), twisting by a constant line.

Every nonzero invariant meromorphic section of \(w^i\otimes\chi\) requires \(\chi=1\) and \(i=-md\) for some \(d\in\mathbb Z\). Then all such sections are constant multiples of \(h^d\), integral precisely for \(d\ge0\). In particular an injective equivariant evaluation of a proposed invariant into a nontrivially twisted line forces it to vanish.

## Why it works

**CHECKED.** The kernel of the character still acts with infinite image. A nonconstant invariant Laurent series can be changed into one \(f\) of positive order \(a\) by inversion or removing a constant. The field \(k((t))\) has finite degree over \(k((f))\). Subtract successive leading terms using \(f^q t^r,\ 0\le r<a\), then use completeness to express every series in the span of those \(a\) powers of \(t\). Continuous automorphisms fixing \(f\) fix the smaller field, so there are only finitely many. Thus invariant Laurent functions are constants.

For a section \(z\), \(z^m h^i\) is such a function on the kernel. Its valuation gives \(m\operatorname{ord}z+i=0\). Now \(z/h^d\) itself is a function invariant under that kernel. The full group fixes its constant value, forcing the character to be trivial. This proof does not require extracting roots of constants.

**PROVED** way to get infinite image. On the formal-module disc of §3.4 the generic rational endomorphism centralizer has dimension four, the special one nine, over the same cyclotomic field. If the action on the disc had finite image, an open subgroup would act trivially and lift to automorphisms of the family. Openness follows by distinguishing finitely many automorphisms on finite jets. Differences of nearby units span the special algebra. Pick nine independent special elements and lift. A generic dependence can be cleared of denominators via the structural action and then specialized, since power series vanishing over the fraction field already vanish over the domain. This contradicts independence. The height and centralizer dimension formulas are **CITED** inputs.

In the source \(m=8\). The dual of a rank-two coefficient module introduces the inverse determinant, so the evaluated candidate homomorphism lies in \(w^{7+3n}\chi\) with nontrivial sign \(\chi\). This excludes the map for every \(n\). Untwisted vectors in \(w^{3n-2}\) instead require \(8d=2-3n\).

## Limits

For finite image, products of the translates of a parameter can be nonconstant invariants. With two parameters an infinite action may fix a whole transverse variable. The argument requires evaluation injective on the module actually under test. Arbitrary scalar extension can lose that property.

## Tried on

- **ARGUED — Yang–Mills (2026-12-22), no direct use.** Gauge flow acts on many variables. An infinite orbit on configurations alone does not force invariant observables to be constant. A transverse Wilson loop already tests this failure.
- **ARGUED — other stabilizer actions in chromatic homotopy (2026-12-22), untested.** First exhibit a one-dimensional invariant stratum with a simple-zero period section and a strict endomorphism dimension drop. Without the latter one needs a different proof of infinite image.
