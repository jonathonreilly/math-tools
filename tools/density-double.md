---
name: Smoothing a double in weighted density coordinates
does: Reflect a weighted minimal boundary smoothly while keeping a curvature lower bound with arbitrary fixed slack.
use_when: The doubled tangential metric has a corner and its second normal derivative has no uniform bound.
kind: construction
field: Weighted Riemannian geometry
status: proved
checked: CHECKED by Codex by isolating the two normal derivative terms and taking a seam limsup.
source: [Weighted doubling](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Spectral-scalar-curvature-and-Urysohn-width-in-dimension-three-October-5-2026/build/sections/04-doubling-bubbles.tex#L11-L113)
found: 2026-12-22
---

## Statement

PROVED · On a smooth Riemannian three-manifold with boundary, in the setting of the cut piece, let $D(g,t)=\mathrm{Scal}_g+2\Delta_g t-|dt|^2\ge1$ for a smooth weight exponent $t$. Suppose the compact smooth boundary components have disjoint locally finite normal collars and satisfy $H-\nu t=0$, $H=\mathrm{div}\,\nu$. On the double there are smooth reflection-invariant data $h,T$, unchanged off the collars, with $g/4\le h\le4g$ on either copy and $D(h,T)\ge1/2$.

## Why it works

Write $g=ds^2+k_s$ and $m=\log(d\mathrm{vol}_{k_s}/d\mathrm{vol}_{k_0})-t$. Then $m'=H-t'$ vanishes at the seam and
$$
D(g,t)=D(k_s,t|_s)-|k_s'/2|_{k_s}^2-(m')^2-2m''.
$$
Reflect $k,m$ evenly, convolve in the normal variable with a positive smooth even kernel and blend back by an even cutoff. Recover $T$ from the smoothed $m,k$. The reflected $m$ is $C^2$, so the only uncontrolled normal term is the negative square. Approaching the seam, the derivative is an average of tensors approaching opposite one-sided derivatives. Convexity gives the required upper limit on its square. Tangential derivatives converge through order two. Choose radii separately on compact collars.

## Limits

Reflecting $t$ independently loses the cancellation. If $m'(0)\ne0$, smoothing $m''$ can have size inverse to the smoothing radius. The factor $1/2$ spends strict slack. CHECKED · The same compactness argument works with any fixed smaller bound than one.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED No direct use seen. Identifying the two faces of a periodic box is different from doubling a weighted minimal boundary. A candidate would first need the vanishing weighted normal derivative.
