---
name: Contracting curves by a saturated conormal presentation
does: Turn positivity on a resolution into a contraction of the entire finite null locus, including intersecting curves.
use_when: Only the reduced inverse image is projective and the relevant ideal need not be flat or locally free.
kind: construction
field: Compact Kähler geometry
status: proved
checked: CHECKED by Codex for the full inverse image, saturation and point-supported correction
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Abundance-after-nonvanishing-for-compact-Kahler-fourfolds-September-27-2026/build/sections/finite-null.tex#L46-L207 (finite null locus and exceptional line) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Abundance-after-nonvanishing-for-compact-Kahler-fourfolds-September-27-2026/build/sections/finite-null.tex#L208-L433 (positive presentation) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Abundance-after-nonvanishing-for-compact-Kahler-fourfolds-September-27-2026/build/sections/finite-null.tex#L434-L491 (contraction criterion)
found: 2026-12-26
---

## Statement

**PROVED in the paper for a result attributed there to Das–Hacon.** Let \(X\) be a normal connected ordinary \(\mathbb Q\)-factorial compact Kähler klt threefold. Let \(\alpha\) be a nef and big real \((1,1)\)-class. If the union \(C\) of irreducible positive-dimensional analytic \(V\) with \(\alpha^{\dim V}V=0\) is a finite union of curves, there is a proper bimeromorphic morphism to a normal compact analytic space, isomorphic off \(C\), whose nontrivial fibres as sets are exactly the connected components of \(C\).

## Why it works

**PROVED.** Resolve and principalize an ideal for a Kähler current singular on the pulled-back null locus. Rationally perturb the exceptional coefficients so \(p^*\alpha=\kappa+[H]/r\), \(\kappa\) Kähler and \(H\) effective integral exceptional on \(p:Y\to X\). Then \(L=\mathcal O(-H)\) is relatively ample and ample on the projective reduction of \(Z=Y\times_X C\) by numerical positivity. Use \(C\) reduced with ideal \(\mathfrak c\). For \(K_m=p_*L^m\), a local presentation of \(\mathfrak c\mathcal O_Y\) by pulled-back generators and relative Serre vanishing for its relation sheaf give
\[
 p_*((\mathfrak c\mathcal O_Y)L^m)=\mathfrak c K_m,\qquad
 K_m/\mathfrak c K_m=f_*(L^m|_Z),\quad f:Z\to C,\quad m\gg0 .
\]
Filter by powers of the nilradical on the **full** \(Z\). Serre vanishing on the reduction and Leray give \(H^1(C,(K_m/\mathfrak cK_m)\otimes A^{-2})=0\) for very ample \(A\) on \(C\).

Every selected curve lies in the image of \(H\), since a curve upstairs dominating it has negative \(H\)-degree. Saturate \(K_m\) by the ideal of the other components of its zero set to obtain \(I\) with radical \(\mathfrak c\). The map to \(I/\mathfrak c I\) changes kernel and cokernel only at finitely many points. The same vanishing persists. Regularity gives a surjection \(A^{\oplus N}\to I/\mathfrak cI\). Its dual linear space embeds in a sum of negative lines. Grauert's coherent-ideal criterion (CITED) contracts the set.

## Limits

**CHECKED.** The vanishing passes through the image because the kernel has no \(H^2\) and the cokernel has no \(H^1\). Since \(I^2\subset\mathfrak c I\), this quotient is the restricted conormal. Replacing the inverse image by its reduction before the pushforward would lose layers. No Kähler property of the target or descent of \(\alpha\) is asserted here. I did not independently verify the analytic-singularity preparation or Grauert's criterion.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No use seen. Collapsing a complex exceptional locus does not estimate fluctuations along it.
- **ARGUED · Kähler minimal models (2026-12-26).** Applicable when the entire null locus is one-dimensional. A null surface immediately defeats the point-supported correction argument in this form.
