---
name: Contracting tails to bound point descendants
does: Push a virtual evaluation fibre onto a weighted projective stack to get an explicit positive lower bound.
use_when: A marked component carries the observable and every lost tree costs more degree than its attachment contributes in dimension.
kind: bound
field: Genus-zero Gromov–Witten theory
status: proved
checked: CHECKED by Codex for multidegrees, the two boundary counts and the stabilizer denominator.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Generalized-Mukai-Conjecture-September-24-2026/build/sections/descendants.tex#L1-L357 (§3, point descendants) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Generalized-Mukai-Conjecture-September-24-2026/build/sections/descendants.tex#L358-L424 (§3, free degrees)
found: 2026-12-26
---

## Statement

**PROVED.** Let \(X\) be a smooth complex projective Fano manifold of positive dimension. Every nonconstant rational curve must have anticanonical degree at least two. Take an integer \(a>0\) with \(-aK_X\) very ample. Suppose a nonconstant map \(f:\mathbb P^1\to X\) represents the numerical class \(\beta\) and \(f^*T_X\) is globally generated. Write \(d=-K_X\cdot\beta,\ b=ad,\ h=d-2\). On the proper genus-zero one-marked stable map stack, summing over actual classes with this numerical degree,
\[
 \int_{[\overline M_{0,1}(X,\beta)]^{\rm vir}}
       {\rm ev}^*[\mathrm{pt}]\,\psi^h\ \ge\ b^{-(h+1)} .
\]
Here \(\psi\) is the first Chern class of the cotangent line at the mark. Covers of \(f\) still satisfy the hypothesis.

## Why it works

**PROVED.** Evaluate over a very general point \(x\). Irreducible maps there are free. Indeed dominance forces surjectivity of the generic evaluation differential, impossible with a negative summand of the pulled-back tangent bundle. Apply this to the nonfree strata. The free map gives a dominant family. On the irreducible locus the virtual fibre class is the ordinary nonempty class of dimension \(h\).

Embed by \(-aK_X\). Retain the component with the mark and replace each tree by a common zero of the map polynomials of order its projective degree. In the universal curve for projective space, twist the map line bundle by the sum of unmarked sides weighted by their subtree degrees. Contract by the line of the marked section. This is an isomorphism near the mark. Fix it at infinity, the leading vector at \((1,0,\ldots,0)\) and translate to annihilate the first polynomial's next coefficient. Inverse scaling gives the remaining coefficients of order \(j\) below leading term weight \(j\), \(1\le j\le b\). They cannot all vanish since a constant root needs at least two attachments. Thus \(\psi\) pulls back from \(\mathcal O(1)\) on this weighted stack. Away from basepoints one recovers the pointed map with its automorphisms.

**CHECKED.** For a nonroot vertex of degree \(b_v\) with subtree degree \(E_v\), the twist gives \(b_v-E_v+\sum_{\rm children}E_w=0\). For a root of anticanonical degree \(d_0\) with \(u>0\) attachments, the image has dimension at most \(d_0+u-2\) by free evaluation and quotient by \(\mathrm{PGL}_2\), or \(u-2\) for a constant root. This is at most \(h-u\) since the trees use at least \(2u\). So every boundary correction of dimension \(h\) pushes to zero. The open part pushes with degree one.

**PROVED.** Degenerate the resulting effective cycle by a weight-homogeneous initial monomial ideal on each affine cone. The top components are coordinate substacks with positive integral multiplicity. Each contributes \(1/\prod_{i=0}^h w_i\). **CHECKED.** Raising homogeneous coordinates on ordinary projective space to the respective powers gives degree \(\prod w_i\) to the stack, including generic stabilizer order. In dimension zero this is precisely \(\deg B\mu_w=1/w\).

## Limits

**CHECKED.** The strict numerical inequality for the boundary is also in [Checks.lean](../work/Checks.lean).

**CHECKED.** Degree-one tails would allow equality in the image dimension count. Dropping the stack structure loses the denominator. I did not verify the virtual pullback machinery or descent on universal moduli charts.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** I see no counterpart of virtual dimension loss under integration of lattice variables. No direct use.
- **ARGUED · Fano quantum periods (2026-12-26).** For a proposed vanishing on a ray, check for a free representative first. Worked for the lower growth input in [shift-annihilator](shift-annihilator.md).
