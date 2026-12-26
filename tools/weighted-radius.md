---
name: Stable weighted surfaces in the original metric
does: Bound intrinsic diameter from a weighted pressure inequality without bounding the conformal factor.
use_when: A stability potential can absorb the ambient normal curvature, but the desired length is unweighted.
kind: bound
field: Geometric analysis
status: proved
checked: CHECKED by Codex for the Jacobi substitution, square completion and length constant. Existence of the cutting surfaces not checked.
source: [Stability, conformal index and diameter](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Spectral-scalar-curvature-and-Urysohn-width-in-dimension-three-October-5-2026/build/sections/02-weighted-surfaces.tex#L75-L278) · [Annular pressure](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Spectral-scalar-curvature-and-Urysohn-width-in-dimension-three-October-5-2026/build/sections/04-doubling-bubbles.tex#L145-L167)
found: 2026-12-22
---

## Statement

PROVED · In a smooth three-manifold $(X,h)$ let $\Sigma$ be smooth closed connected two-sided, with metric $k$, normal $\nu$, $B=\nabla\nu$ on tangents and $H=\mathrm{tr} B$. Smooth ambient $T,\mu$ satisfy $H-\nu T=\mu$ along $\Sigma$. Assume for every smooth $\phi$ on $\Sigma$,
$$
\int_\Sigma e^{-T}(|d\phi|^2-Q\phi^2)\ge0,\quad
Q=\mathrm{Ric}_h(\nu,\nu)+\mathrm{Hess}_h T(\nu,\nu)+|B|^2+\nu\mu .
$$
If $D(h,T)+\mu^2-2|d\mu|_h\ge c>0$ there, $D(h,T)=\mathrm{Scal}_h+2\Delta_hT-|dT|^2$, then $\mathrm{diam}_k\Sigma\le2\pi/\sqrt c$ and $\Sigma$ is a sphere or real projective plane.

## Why it works

Take $p$ the log of the positive first eigenfunction of $-\Delta_k+\nabla T\cdot\nabla-Q$. Then $-(\Delta_k-\nabla T\cdot\nabla)p\ge Q+|dp|^2$. The Gauss equation cancels the normal Ricci and Hessian terms for $U=T|_\Sigma-p$, giving $D(k,U)\ge D(h,T)+\mu^2+|B|^2+2\nu\mu+|dp|^2$. Integrating gives positive Euler characteristic.

CITED and reproduced · The conformal index method uses a minimizing geodesic of $e^{-2U}k$ but parameterizes by $k$-length. Insert $\phi=e^{-U/2}\psi$ into its index form, using conformal Gauss curvature at least $e^{2U}(c+|dU|^2)/2$. What remains is bounded above by $2(\psi')^2-c\psi^2/2$ after subtracting $(\psi'+U'\psi/2)^2$ and the nonnegative transverse derivative contribution. Test with the first Dirichlet sine.

## Limits

Volume-constrained stability is insufficient for this proof. For $D\ge1/2$ and $|d\rho|\le2$, the pressure $\cot(\pi(\rho-a)/(b-a))$ on a band of width $b-a>69$ gives $2|d\mu|\le(1+\mu^2)/4$ and hence diameter at most $4\pi$. The interface must stay inside the band.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED No use seen for four-dimensional gauge configurations. A stable geometric wall and a Jacobi form with this potential are additional requirements.
