---
name: Quadratic drift reserve from a prescribed graph
does: Trade an unrestricted logarithmic drift for a squared drift gain by enlarging a complete metric.
use_when: A spectral inequality produces a positive weight whose logarithm has no uniform bound.
kind: construction
field: Weighted scalar curvature
status: proved
checked: CHECKED by Codex for the weighted divergence, normal square completions and final constant. Global elliptic existence not independently verified.
source: [Reserve and graph equation](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Spectral-scalar-curvature-and-uniform-Urysohn-width-October-5-2026/build/sections/preprocessing.tex#L63-L99) · [Existence and scalar comparison](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Spectral-scalar-curvature-and-uniform-Urysohn-width-October-5-2026/build/sections/preprocessing.tex#L218-L441) · [Completion of the reserve](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Spectral-scalar-curvature-and-uniform-Urysohn-width-October-5-2026/build/sections/preprocessing.tex#L441-L534)
found: 2026-12-22
---

## Statement

PROVED · Let $h$ be a smooth complete metric on a connected boundaryless $n$-manifold, $n\ge4$, and $w$ smooth real. Set $\mathcal D(h,w)=\mathrm{Scal}_h+2\Delta_h w-|dw|_h^2$, $\Delta=\mathrm{div}\nabla$. There is a smooth solution $u$ of
$$
\mathrm{div}_{h,w}(l\nabla_hu)=p=10(u-w),\quad
l=(1+|du|_h^2)^{-1/2},\quad \mathrm{div}_{h,w}X=\mathrm{div}_h X-dw(X).
$$
For $h^+=h+du^2$ (tensor square) and $t^+=w-\log l-u$,
$$
h^+\ge h,\qquad \mathcal D(h^+,t^+)\ge\mathcal D(h,w)+(t^+)^2-100n-203.
$$
A positive supersolution $(-4\Delta+\mathrm{Scal})v\ge v$ gives the input $\mathcal D(h,-2\log v)\ge1$.

## Why it works

On closed extensions use continuation from zero drift, the positive height derivative 10 and the angle equation for gradient control. On fixed normal balls the barrier $\pm(C+(R-r)^{-1})$ near the boundary has bounded mean-curvature flux divergence. Interior cutoff divided by graph angle controls the slope locally. Extract over an exhaustion. CITED · The elliptic estimates behind continuation and compactness.

The update $w-\log l$ preserves weighted volume. For $s=|du|>0$, $k=ls$, normal $e=\nabla u/s$, $K=-e(\log k)$, level second form $J$ and $H=\mathrm{tr}\,J$, the graph comparison uses $M=H-e(w)-K=p/k$. The term $2e(M)$ cancels the mixed term $-2MK$ since $e(M)=MK+10(s-e(w))/k$. Subtracting $u$ from the drift adds $-2(lp+k^3 K/l)-k^2$ by the weighted divergence identity. The remaining squares in $J,K,p$ have respective lower bounds $-100(n-1),-(10l-k^2)^2,p^2/2-2(10-l)^2$, leaving also $20ks-k^2$. Since $(-\log l)^2\le s$, $(t^+)^2\le p^2/50+2s$. For $s<1$ spend another 2, otherwise $20ks\ge2s$. Use continuity at critical points and $u=w$ on flat interiors.

## Limits

The new density after subtracting $u$ changes. Distances can grow without a reverse bound. Positive spectral input uses a separate positive-solution theorem. The dimension cost matters.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED No direct use seen. The coefficient grows with configuration dimension, and the graph changes the operator and the measure. Testing on the physical four-torus with its flat metric gives no positive scalar reserve from a constant test.
