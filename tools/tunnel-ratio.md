---
name: Transverse cutoff for relative tunnelling errors
does: Read a displacement as a multiplicative change of a positive, exponentially small integral.
use_when: The dominant path has a long longitudinal segment on which an isotropic Taylor error is too large.
kind: comparison
field: Semiclassical analysis
status: proved
checked: CHECKED here by differentiating the norm along the full segment and bounding both omitted tails
source: [Family 275, §4, uniform displacement law](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Continuum-Coulomb-hardness-with-binary-nuclear-charges-September-24-2026/Continuum-Coulomb-hardness-with-binary-nuclear-charges-September-24-2026.pdf)
found: 2026-12-22
---

## Statement

PROVED mechanism, with the integral hypotheses isolated here. In $\mathbb R^3$ let $|u|=1$, $|\delta|\le2S$, $m,S\ge0$, $m+S\le D^{1/4}$, $D\to\infty$. Use a common positive measure $\mu$ on $|v|\le D/8$ of mass at most $CD^2$. Put
\[
 T_b=\int e^{-|Du+v+b|-|v|+F_b(v)}\,d\mu(v),\quad b=0,\delta .
\]
Assume $|F_b|\le Cm$, $|F_\delta-F_0|\le CmS/D$ and $T_0\ge C^{-1}e^{-D-Cm}$. With constants depending only on $C$,
\[
 T_\delta/T_0=e^{-u\cdot\delta}
 [1+O(mS/D+S^2/D+SD^{-1/4}+e^{-c\sqrt D})].
\]
CHECKED here under these sufficient hypotheses. In the paper the comparison is of capped surrogate hoppings before passing to true orbitals.

## Why it works

Write $v=zu+w$, $w\perp u$. On $|w|\le D^{3/4}$ the distance gradient differs from $u$ by $O(|w|/D)$ even when $z$ is large and negative. Its Hessian costs $O(1/D)$. This gives a bounded log error on the whole tube. Outside it the excess distance is at least $z+|v|=|w|^2/(|v|-z)\ge4\sqrt D$. Allow $4S$ for displacement and rescaling. The lower bound on $T_0$ absorbs the common volume and field loss. Positivity allows integration of the relative bounds.

## Limits

A useful asymptotic requires $SD^{-1/4}=o(1)$ for this cutoff. Cancellation between paths can erase the required lower bound. I did not check the single-well oracle or the replacement of every true orbital by its surrogate.

## Tried on

- Yang–Mills mass gap (2026-12-22) — ARGUED, untested. A positive localized winding contribution might admit a tube estimate for the ratio of two geometries. Test the common-measure hypothesis and the lower bound after summing gauge orientations first. Signed character sums and exponentially many paths are immediate obstacles.
