---
name: Correcting a quotient before a missing incoming boundary
does: Lift through an extension without changing a primary test by clearing the leading obstruction on an earlier page than the tail.
use_when: A restricted tower omits an incoming differential needed by the full calculation.
kind: local-to-global
field: Stable homotopy theory
status: proved
checked: Codex checked the comparison ranges, two obstruction components and degree shifts conditional on the reported cochain ranks.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Kervaire-Invariant-Problem-at-the-Prime-Three-September-24-2026/paper.pdf §§6.1–6.2, 6.4–6.5, relative tower and correction, with §7 finite lemma
found: 2026-12-22
---

## Statement

**PROVED.** At three let \(M=S/3,\ i:S\to M,\ q:M\to\Sigma S\). Suppose given the triangle and \(F\) of the [truncated cube](truncated-cube.md), in particular \(\pi F=x^3 1_M\) and a nonzero primary test in degrees \(0,324\). Write \(F_s\) for the Brown–Peterson Adams tower, with decreasing Adams–Novikov filtration on homotopy and finite filtration in each stem. Assume
\[
 ix^3\in F^{10}\pi_{318}M,\qquad
 v_1:E_6^{10,328}(M)\to E_6^{10,332}(M)\ \text{is zero},
 \qquad E_{10}^{f,322+f}(M)=0\quad(f\ge14,\ f\equiv2\bmod4).
\]
Then there exists a correction \(\Sigma^{322}M\to F_2T\) with the same underlying quotient as \(F\). One obtains \(a_1:S^{323}\to M\) with the same nonzero \(\mathcal P^{81}\) test. Its boundary \(qa_1=\Sigma\theta\) gives an actual order-three class in stem 322 by the **CITED** strong criterion.

## Why it works

**CHECKED** page comparison. Truncate the tower at \(F_2\), keeping absolute indices. On \(E_2=E_5\) comparison onto the full tower is surjective for \(f\ge2\), bijective for \(f>2\). Only incoming boundaries into 2 were lost. To lift a cycle one needs surjectivity here and injectivity in its target. To lift a boundary one also uses surjectivity at the source and injectivity here. Thus comparison remains onto for \(f\ge2\), bijective for \(f\ge7\) on \(E_6=E_9\) and \(f\ge11\) on \(E_{10}\). Sparseness comes from internal degrees divisible by four. An incoming \(d_9\) into filtration ten could start at one.

**PROVED** obstruction splitting. The endomorphism spectrum of \(M\) splits as \(M\vee\Sigma^{-1}M\). Evaluating on the bottom has a section sending \(i\) to \(1_M\) by a unital multiplication, since \(3\,1_M=0\). The other summand precomposes with \(q\). Lift \(ix^3\) to filtration ten, send it into \(F_2\) and apply the section. The obstruction to lifting the quotient is postcomposition by the attaching map \(\Sigma^3M\to M\). Its first component vanishes after forgetting filtration because \(F\) exists, and \(\pi_{321}F_2M\to\pi_{321}M\) is injective since the two omitted layers have zero degree-322 homotopy.

The second component acts on the lift by a fixed \(\Sigma^4M\to M\). On Brown–Peterson homology it multiplies by a scalar times \(v_1\), the sole degree-four direction. Clear filtration ten on **page six**, where both slots compare. The image then starts at filtration fourteen by sparseness. Clear that tail on **page ten**, where comparison is now safe. Finite filtration finishes the lift.

Subtract the correction. Its filtration at least two makes the additive primary extension invariant zero, since the pushout for a composite of two homology-zero maps splits. The difference lifts to \(M\), retaining the primary invariant. Its section component also has filtration at least two by the two omitted layers in stem 322. Subtract that component to factor through the top source quotient, obtaining \(a_1\). The Moore triangle gives \(3\theta=0\) in homotopy.

## Limits

**PROVED** source of the first input. In §6.2 the reduced Bockstein of a leading class \(y+\mu v_1^{26}[t_1]\) is \(B(y)\) since \([t_1]^2=0\). Its cube is a boundary by §7, raising filtration six to ten. The [unknown differential](unknown-differential.md) and [deficit bound](deficit-cone.md) supply the other inputs. I did not regenerate the cubic boundary witness or verify the large rank tables. Vanishing in the full tower at the wrong page is insufficient.

## Tried on

- **ARGUED — Yang–Mills (2026-12-22), no direct use.** Any proposed elimination of short scales must first identify an additive test unchanged by the corrections. The trace exponential does not have this property.
- **ARGUED — hidden extensions in stable homotopy (2026-12-22), worked in the source.** Before importing a vanishing, list the incoming filtrations removed by the truncation. The pair \(1\to10\) invalidates the naive last-page comparison here.
