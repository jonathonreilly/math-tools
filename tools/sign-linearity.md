---
name: Linearity from disjoint increments and a sign rule
does: Forces a multivariable functional to be a constant times a product of widths without assuming continuity.
use_when: Disjoint perturbations have zero mixed difference and a freely movable threshold controls the sign.
kind: rigidity
field: Arithmetic geometry
status: proved
checked: CHECKED by hand here using disjoint intervals of values and induction through zero widths.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/build/main.tex#L8281-L8381 (§13, linearity lemma and differences on a vertex cover)
found: 2026-12-27
---

## Statement

**PROVED.** Here is the finite-support version. On each of finitely many axes take finitely supported real functions on an infinite set of sites, with width \(w_i\) their sum plus a fixed offset. Let \(h\) be real valued on the resulting product. Suppose at every base point \(\Delta_P\Delta_T h=0\) for disjoint nonnegative increments on one axis, where \(\Delta_P h(x)=h(x+P)-h(x)\). Suppose \(h\prod_i w_i\ge0\) when no width vanishes. Then \(h=c\prod_i w_i\) for one \(c\ge0\). The same argument works with additive masses if every difference admits positive and negative parts and any real mass is available at a fresh site disjoint from that difference.

## Why it works

**CHECKED.** Extend the difference identity to signed increments by translation and subtraction. On one axis shift two configurations of unequal widths together at a fresh site until their widths straddle zero. Their difference in values is unchanged, hence ordered. If two values at equal width differed, transporting the pair to each real width would give uncountably many nonempty disjoint open intervals of values. Each would contain a different rational. Thus the value depends only on width. An increment at one site has the same effect after any width change at a second site. Additivity and order give linear increments, and the sign rule kills the intercept.

Fixing the other nonzero widths and multiplying by the sign of their product gives the same result on each axis. At a zero width use disjoint positive \(P,T\) and \(h(x)=h(x+P)+h(x+T)-h(x+P+T)\). Induct on the number of zero widths.

**PROVED, application.** Apply to a mixed difference over vertices meeting every nonnull edge. The remaining axes have the sign from the unique possible cohomological degree. Full differences fix the coefficient. This lemma is self-contained. The application uses the frame and disjointness laws in §§11–13, with the Artin paper providing positive corrections.

## Limits

Full signed shifts through zero matter. For a domain of strictly positive widths a nonnegative additive site-dependent functional can obey the difference rule without depending on total width. Merely small mixed differences have no automatic exact consequence.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), failed on raw pressure.** Vary the couplings of two disjoint plaquette sets. The mixed derivative of log partition function is their connected covariance. Disjointness alone does not give exact independence. Test the putative identity on opposite faces of an elementary cube with the four side couplings active. A nonzero connected contribution rules out direct use. A subtracted functional would need its own sign rule.
