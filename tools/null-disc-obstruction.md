---
name: Quartic obstruction along a Levi-null direction
does: Rule out bounded infinitesimal disc cost by eliminating lower harmonics and averaging the first radial obstruction.
use_when: An indefinite quadratic form vanishes on the desired tangent and quartic boundary terms remain.
kind: counterexample
field: Several complex variables
status: proved
checked: Codex checked the mixed conjugate, cubic frequencies and fourth-order mean.
source: https://arxiv.org/pdf/2612.37539v1 §2, pp. 4–5, Proposition 4
found: 2026-12-31
---

## Statement

PROVED. In the unit tridisc take
$$D=\{\mathrm{Re}\,z_1-|z_2|^2+|z_3|^2+|z_2+z_3|^4<0\},\quad X=(0,1,1).$$
As $\delta\downarrow0$, $\kappa_D((-\delta,0,0);X)\to\infty$. Here $\kappa_D(z;X)$ is the infimum of $|\lambda|$ over holomorphic unit discs into $D$ with center $z$ and $\lambda\phi'(0)=X$. The tangent is null for the boundary Levi form at zero.

## Why it works

CHECKED. A bounded sequence of costs gives by Cauchy estimates and normal families a limiting disc $(f,g,h)$ centered at zero in the closed region with derivative $cX$, $c\ne0$. Write $s=(g+h)/\sqrt2$, $r=(g-h)/\sqrt2$. Then
$$\mathrm{Re}\, f-2\mathrm{Re}(s\overline r)+4|s|^4\le0.$$
Here $s'(0)=\sqrt2c$ and $f',r'$ vanish at zero. The quadratic harmonic from $f$ must vanish since it otherwise takes positive values. The cubic terms have frequencies three and one, hence zero mean. Nonpositivity forces each to vanish, including the quadratic coefficient of $r$. At fourth order both the pure harmonic and the mixed frequency-two term average to zero, leaving $16|c|^4>0$ after division by the radius to the fourth.

## Limits

This proves divergence without a rate. Another negative tangent could contribute a compensating negative fourth-order mean through its quadratic jet. I did not verify the paper's full two-sided estimates in the other signatures.

## Tried on

- Yang–Mills (2026-12-31). ARGUED, no direct use. Flat quadratic directions alone give no family of holomorphic discs satisfying this one-sided boundary constraint.
