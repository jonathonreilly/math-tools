---
name: Counting compact orbits against locally finite representatives
does: A nonsingular periodized pairing forces a lower bound on deck orbits even for infinite divisors.
use_when: Every ordinary class has a locally finite expansion in compact pieces and a fundamental period has many independent compact tests.
kind: counting
field: Topology of cyclic covers
status: proved
checked: CHECKED by Codex for the translate convention, fraction-field elimination and support requirements.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Global-Spherical-Shells-on-Minimal-Surfaces-of-Class-VII-September-24-2026/build/sections/conclusion.tex#L49-L186 (§7, Laurent pairing and orbit count)
found: 2026-12-26
---

## Statement

**PROVED (pairing form).** Let \(S\) generate a proper free orientation-preserving cyclic action on an oriented four-manifold \(Y\). Take \(e_i\in H_c^2(Y;\mathbb Q)\), \(1\le i\le d\), and write \(ta=(S^{-1})^*a\). Assume
\[
 P_{ij}(t)=\sum_{k\in\mathbb Z}\langle e_i,t^ke_j\rangle t^k
\]
has nonzero determinant over \(\mathbb Q(t)\), for instance because \(P(1)\) is nonsingular. Suppose the ordinary images of these classes are dual to locally finite sums of translates of \(q\) compact oriented cycles of dimension two, with rational coefficients. Then \(q\ge d\).

## Why it works

**CHECKED.** Integration against translates gives \(Q(a,C)=\sum_k(\int_{S_*^k C}a)t^k\). Compact supports make these polynomials Laurent. Changing \(a\) to \(ta\) shifts the coefficient at \(k\) to the old one at \(k-1\). The second variable of \(P\) has the opposite shift. For \(q<d\), annihilate the \(q\) columns \(Q(e_i,C_\ell)\) over the fraction field by a nonzero row \(f\) and clear denominators. Now \(x=\sum f_i(t)e_i\) still has compact support. It annihilates each translate of each compact piece, hence every translate of each locally finite representative by a finite sum. Thus \(fP=0\), impossible.

**PROVED.** For \(S=T^n\), periodization evaluates the pairing at one on the \(n\)-period quotient. A negative definite intersection form there suffices for independent periodized classes. Each orbit for \(T\) splits into at most \(n\) for \(S\).

## Limits

**CHECKED.** Two unrestricted locally finite chains need not pair. A singular matrix at one gives no converse obstruction. I did not check the construction of the compact classes or compactness of every divisor component.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No direct use. This lower bound on the number of generators offers no upper bound on the trace weighted by energy.
- **ARGUED · Global spherical shell problem (2026-12-26).** If \(d\ge n b_2-C\) and every downstairs rational curve gives one deck orbit, then \(nr\ge d\) forces \(r\ge b_2\) for large \(n\). Worked at the counting step in §7.
