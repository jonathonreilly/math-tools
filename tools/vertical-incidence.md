---
name: Forcing incidence by a negative vertical divisor
does: Turning a vertical prime into an exact pullback forces an intersection usable for induction on constants.
use_when: A chosen divisor stops dominating a Mori base and a horizontal boundary component may miss it.
kind: local-to-global
field: Birational geometry
status: proved
checked: CHECKED by Codex for pullback of the section and the degree recurrence
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Arithmetic-Stein-degree-bounds-for-log-Calabi-Yau-pairs-September-25-2026/build/paper.tex#L89-L129 (arithmetic bound) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Arithmetic-Stein-degree-bounds-for-log-Calabi-Yau-pairs-September-25-2026/build/paper.tex#L661-L835 (vertical lemma and incidence) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Arithmetic-Stein-degree-bounds-for-log-Calabi-Yau-pairs-September-25-2026/build/paper.tex#L946-L1123 (vertical case)
found: 2026-12-26
---

## Statement

**PROVED.** In characteristic zero let \(U\to Z\) be a projective contraction of normal projective varieties, \(U\) \(\mathbb Q\)-factorial of Fano type over \(Z\) (some effective klt boundary makes the negative adjoint relatively ample). For a vertical prime \(P\), a relative \((-P)\)-negative minimal model program gives \(U'\to Z'\to Z\) with \(Z'\to Z\) birational, \(P'\) surviving and \(mP'=f^*T\) for \(f:U'\to Z'\), some positive integer \(m\) and nonzero effective Cartier \(T\). Every horizontal prime survives and sees a nonzero divisor on its normalization.

**PROVED application.** If \(X/k\) is normal integral projective of dimension \(d\ge1\), \(H^0(\mathcal O_X)=k\), with effective rational \(B\), \((X,B)\) lc and \(K_X+B\sim_{\mathbb Q}0\), the constant field degree of a component \(S\) of coefficient \(\ge t>0\) is at most \(N(d,t)\). This bounds the Stein degree even before normalization.

## Why it works

**PROVED.** Subtract \(P\) from a sufficiently large pullback containing it. This proves relative pseudo-effectivity of \(-P\). Absorb a small negative multiple into the ample part of a big klt boundary. Minimal model and base point freeness (CITED) make \(-P'\) semiample. Negativity prevents contracting \(P\), and all steps are trivial over the generic fibre. The contraction of \(-mP'\) has the same generic constants. Descend the canonical section of its **dual** by \(f_*\mathcal O=\mathcal O\). This yields the actual equality. A horizontal prime maps onto \(Z'\).

To arrange a horizontal prime, first make \(S\) relatively ample. If the base is a point use a bounded complement of index \(n\) containing \(bS\), \(0<b<t\) rational. Extract discrepancies of the underlying variety below \(1/n\), which have coefficient one for the complement, and run a canonical program to a Mori space. If the centre becomes vertical over a positive-dimensional base, recover its valuation on a Fano type model. The pushforward of the earlier big pullback of \(S\) must have a horizontal component. It can only come from an extracted coefficient-one divisor \(E\). Force incidence as above.

## Limits

**CHECKED.** A component \(J\) of \(P'|_{E^\nu}\) enters the different with coefficient at least \(1/n\) by indexed adjunction. With \(M(u)=\max_{r<d,\ r\ge1}N(r,u)\), the tower of constants gives degree at most \(M(1)N(d-1,1/n)\). Each conjugate image of \(J\) meets at most \(2/b\) conjugate branches containing that image, by slicing to a klt surface, taking a smooth quotient cover and blowing up the point. Conjugacy covers every branch, giving the product bound times \(2/b\). For curves \(N(1,t)=\lceil2/t\rceil\) suffices. Other branches use generic-fibre induction or the valuation orbit bound. I did not reprove extraction, complements or adjunction. The argument requires all positive thresholds in smaller dimensions.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No use seen. Neither birational modification nor forced incidence controls a Wilson integral.
- **PROVED · Stein-degree conjecture (2026-12-26).** Works for ordinary rational pairs over a point. A relative version would need control of the induced constants over the relevant base stratum.
