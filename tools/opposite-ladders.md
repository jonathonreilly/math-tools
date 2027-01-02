---
name: Shift estimation from opposite spectral ladders
does: Recover an opposite offset by eliminating a common quadratic dispersion with four observations.
use_when: Two chiralities sample one unknown curve at arguments shifted by opposite amounts.
kind: comparison
field: Anyon spectroscopy
status: proved
checked: Codex checked both quadratics and the leading cubic correction by hand
source: https://arxiv.org/pdf/2612.35605v1 Supplement §§S2.2–S2.3, pp. 12–13, (S23)–(S28)
found: 2026-12-26
---

## Statement

PROVED. For fixed radial index, $\ell\ge1$, $-1/2<s\le1/2$, suppose $X_{\pm(\ell+j)}=f(A+j\pm s)$ for $j=0,1$, with $f$ of degree at most two. Write $\Delta_\pm=X_{\pm(\ell+1)}-X_{\pm\ell}$. When $\Delta_++\Delta_-\ne0$,
\[
 s=\tfrac12+\frac{X_\ell-X_{-(\ell+1)}}{\Delta_++\Delta_-}.
\]
For two-dimensional point Coulomb binding take $X=1/E$ measured from dissociation, $A=n+\ell+1/2$ and $f(z)=-z^2/\mathrm{Ry}$.

If instead $w_j^\pm=g(\ell+j\pm s)$ are adjacent transition frequencies with an unknown common smooth curve, set $\delta_j=w_j^+-w_j^-$, $\bar w_j=(w_j^++w_j^-)/2$. Then $(\delta_0+\delta_1)/(4(\bar w_1-\bar w_0))$ is exact for quadratic $g$ with nonzero denominator.

## Why it works

CHECKED. Centre at $A+1/2$. The numerator in the first formula uses opposite offsets $s-1/2$ and $1/2-s$, so only the linear part survives. The denominator is twice the central derivative. For the second formula recenter at $\ell+1/2$. Even orders cancel. The numerator has linear term $4sg'$ and cubic term $(s/2+2s^3/3)g'''$. The denominator has $4g'$ and $(1/6+2s^2)g'''$. The first relative correction is $(1/12-s^2/3)g'''/g'$ where the expansion is controlled and $s g'\ne0$.

## Limits

The frequency estimate can be unstable near a stationary point. Odd chirality-dependent forces imitate the shift. Smoothness without a derivative hierarchy gives no accuracy guarantee. I did not check the core simulations, semiclassical dipole matching or experimental feasibility.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No current use. Opposite centre twists of SU(2) coincide, so this two-ladder identification fails before fitting.
