---
name: Two-scale marker under transported strain
does: Keep a macroscopic deficit bound while testing slope growth with an arbitrarily fine transported marker.
use_when: A flow compresses near a symmetry axis but the neighbourhood of controlled strain may be tiny.
kind: multiscale
field: Active scalar equations
status: proved
checked: CHECKED the moving-square estimate, shell normalization and early-exit inequality by hand.
source: https://hexagonmath.org/2612.08266v1 Growth along the solution, deficit and records subsections
found: 2026-12-26
---

## Statement

PROVED mechanism, stated with the local flow assumptions exposed. Fix $M>0$. Let a smooth planar incompressible velocity preserve both axes, with speed at most $U>0$. Let $\theta$ be transported, odd in each variable and in $[0,1]$ in the first quadrant. If $\int_{[0,1]^2}(1-\theta_0)\le2/M$, then for times $0\le t\le1/(2U)$ the same bound holds on $[0,1/2]^2$.

For $b,R,T>0$, suppose on $[0,T]$ in the square $[0,R]^2$, $a=-\partial_1u_1$ satisfies $a(t,0)\ge d+\sigma$ and $|a(t,x)-a(t,0)|\le\sigma$, $d,\sigma>0$. If $b e^{(d+2\sigma)T}<R$ and $\theta_0(b,b)\ge Mb$, some $t\le T$ has $\|\nabla\theta(t)\|_\infty\ge M e^{dT}$.

## Why it works

CHECKED. Shrink the square from side $1/2+Ut$ at speed $U$ up to observation time. The relative boundary flux of the nonnegative deficit cannot increase its integral. For the marker path $(X,Y)$ from $(b,b)$, axis invariance and incompressibility give $X'/X\le-d$ and $(\log XY)'\le2\sigma$ by averaging $a$ along the two coordinate segments. Even an early exit through $Y=R$ gives $X\le b^2e^{2\sigma T}/R<b e^{-dT}$. Compare its unchanged value with zero on the vertical axis.

PROVED application. Mix a smooth odd plateau of slope scale $M$ with one of slope $1/b$ with weight $Mb\le1$ on the fine one. Keep initial slope $O(M)$ while choosing $b$ only after a trial slope bound gives $R$. For integers $n\ge1$ and $M=2^{4n+3}$ every square $(w,2w)^2$, $w=2^{-j-1}$, $n\le j<2n$, retains at least $w^2/2$ scalar integral. A mixed kernel bounded below there by $m(2^n)/(128\pi w^2)$ collects at least $m(2^n)/(256\pi)$ per square. This is how the large strain is supplied.

## Limits

The kernel sign, localization and slope-to-radius implication require separate PDE estimates. I did not replay the paper's formal development. The conclusion is a record at some time, with tunable data. It does not establish blowup from one datum.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no matching incompressible transport or axial sign law.
- Finite-time singularities in enhanced Euler transport (2026-12-26) — ARGUED test whether one fixed smooth profile supplies markers at arbitrarily small scales. With oddness in both axes a smooth datum is $O(b^2)$ on the diagonal, defeating this literal iteration.
