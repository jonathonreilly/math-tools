---
name: Sharp conformal conversion of charge into mass decrease
does: Trade a fixed conformal lower bound for an optimally large flux coefficient under a curvature discriminant.
use_when: A divergence equation can export a conserved charge but its mixed gradient term has to be paid pointwise.
kind: comparison
field: Geometric inequalities
status: proved
checked: Codex derived a Cauchy–Schwarz upper bound matching the constructed supremum and checked the two area branches.
source: OpenAI math [260.02 §6, flux profiles, filled flux conversion and uncharged metric](https://github.com/openai/math/blob/25d68c071b/preprints/A-Charged-Reduction-of-the-Spacetime-Penrose-Inequality-in-Spatial-Dimensions-at-Least-Four-October-5-2026/paper.pdf) and [260.01 §8, prepared numerical inequality](https://github.com/openai/math/blob/25d68c071b/preprints/The-spacetime-Penrose-inequality-with-charge-and-original-data-rigidity-October-5-2026/paper.pdf)
found: 2026-12-28
---

## Statement

**PROVED** For $k=n-1\ge2$, $a=k-1$, $0<s<1$, put $y_0=\log(1-s^2)/a$. For any $\delta>0$ there exist smooth functions $L,H$ on $\mathbb R$ with $L>0,\ L(0)=1,\ L'\ge0,\ H=0$ on $(-\infty,y_0]$, $\operatorname{supp}H'\Subset(y_0,0)$ and
\[
 0\le H'\le k e^{ay}L\sqrt{a(a+2L'/L)},\qquad ks-\delta<H(0)\le ks .
\]
Define $B(0)=0,\ B'=e^{ay}L$. On a region with smooth metric $g$, divergence-free $E$ and $R_g/2\ge ka|E|^2/2$, a smooth solution
\[
 k\Delta_g B(y)=\operatorname{div}_g(H(y)E),\qquad y\ge y_0
\]
gives $R_{e^{2y}g}\ge0$ and metric lower bound $e^{2y_0}g$.

For the mass statement assume the equation on a smooth complete one-ended filling without boundary with smooth extended $E$ (divergence may be nonzero inside), $g-\delta_{\rm Eucl}=O_2(r^{2-n})$, finite ADM energy, $y=O_2(r^{2-n})$ and limiting outward flux of $E$ equal to $\omega_k Q$, $\omega_k=|S^k|$, $Q\ge0$. Subscripts count Cartesian derivatives with one extra power of decay each. The energy drops by $H(0)Q/k$ in ADM normalization $1/(2k\omega_k)$.

## Why it works

**PROVED** Start with $L^2=(1-(1-s^2)e^{-ay})/s^2$. Smooth the lower endpoint by cutting off $L'$ near $y_0$ and integrating backward from the unchanged part. On that part the allowed $H'$ equals $kae^{ay}/s$. Cut it off just inside both endpoints. The conformal curvature inequality is the positive quadratic with coefficients $ka/2,\ k(a/2+L'/L)$ and mixed term $-H'E(y)/B'$. Integrating the equation over the whole filling uses $B'(0)=1$ and no inner flux. Its curvature conclusion applies only where the specified source bound and closure hold.

**CHECKED** Put $U=e^{ay},\ W=e^{ay}L^2$. Then $H'/k\le\sqrt{U'W'}$. Cauchy–Schwarz gives
\[
 H(0)/k\le\sqrt{(1-e^{ay_0})(1-e^{ay_0}L(y_0)^2)}<s.
\]
Thus $ks$ is the sharp supremum, unattainable for a positive smooth profile. If a neutral comparison provides half the area radius $X=(A/\omega_k)^{(k-1)/k}$ after deformation, the retained factor is $e^{ay_0}=1-s^2$. The envelope of $sQ+(1-s^2)X/2$ is $(X+Q^2/X)/2$ for $X>Q$ and $Q$ for $0<X\le Q$.

## Limits

**CITED** The neutral comparison is an input in both applications. **PROVED** The papers solve for $B(y)$ with bounded coefficient $H\circ B^{-1}$ extended by zero below the floor in their specific geometries. I checked neither general solvability nor their exhaustion estimates. Fix the smooth profile before taking the geometric limit. A free inner boundary changes the integrated flux.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — Try the derivative-product inequality on a paired interpolation of the two torus measures, after cancelling common bulk terms. Kill it if the integrated positive budgets are extensive or if no signed response is left after projection. Untested. Coverage gives a finite-dimensional obstruction to using a raw difference of extensive moments.
- **ARGUED** Higher-dimensional Penrose bounds with magnetic sources (2026-12-28) — Test first for a closed flux with the required pointwise norm. A field with nonzero divergence in the comparison region leaves an uncontrolled term.
