---
name: Trimming an annulus at the vorticity scale
does: Convert excess Dirichlet energy into two logarithmic boundary costs and a vorticity-controlled middle.
use_when: A holomorphic remainder stores large energy at both boundaries of a planar annulus.
kind: multiscale
field: Steady Navier–Stokes equations
status: proved
checked: CHECKED by Codex (retaining both endpoint terms in each Laurent integral and improving the middle constant).
source: https://hexagonmath.org/2612.07481v1 §§1.1 and 2, Laurent decay lemma and annular theorem
found: 2026-12-27
---

## Statement

PROVED. For a divergence-free $W^{1,2}$ field $w=(u,v)$ on $0<r_1<|z|<r_2$, set $D=\int|\nabla w|^2$, $B=\int|u_y-v_x|^2>0$, $\lambda=\sqrt{2+D/B}$. If $r_2/r_1>\lambda^2$, the Dirichlet integral over $\lambda r_1<|z|<r_2/\lambda$ is at most $22B/3$.

CHECKED refinement. The same assumptions give $(1+\sqrt{3/2})^2 B<5B$. This improvement concerns the middle energy only.

PROVED with a CITED basic annular inequality. If also $-\Delta w+(w\cdot\nabla)w+\nabla p=0$ weakly, let $\bar w(r)$ be the circular mean, $m=\max|\bar w(r)|>0$, $\mu=1/(r_1m)$. For any radius ratio,
$$|\bar w(r_2)-\bar w(r_1)|^2\le C B[\log(2+D/B)+\log(2+\mu/\lambda)]$$
with universal $C$. If $B=0$ or $m=0$ the difference vanishes.

## Why it works

Split $u-iv=A+F$ by solving $\bar\partial F=i(u_y-v_x)/2$ with zero-extended right side on the plane. CITED Beurling isometry gives $\|\nabla F\|_2^2=B$. The remainder $A$ is single-valued holomorphic. CHECKED. For either Laurent exponent $\pm k$, $k\ge1$, write $t=(r_1/r_2)^{2k}$. Its retained Dirichlet fraction is $(\lambda^{-2k}-t\lambda^{2k})/(1-t)\le\lambda^{-2}$. Angular orthogonality adds these estimates. Thus the middle gradient norm divided by $\sqrt B$ is at most
$$1+\frac{\sqrt{D/B}+1}{\sqrt{2+D/B}}\le1+\sqrt{3/2},$$
by weighted Cauchy–Schwarz. Each collar costs at most $\sqrt{B\log\lambda/(2\pi)}$ in mean change. Either the maximum is already small or the middle maximum is at least half as large, reducing the parameter there to at most $2\mu/\lambda$. This makes the two logarithms additive.

## Limits

A multivalued logarithm would introduce a mode with no power gain. The external steady-flow estimate, pressure bounds and sharpness constructions were not rechecked.

## Tried on

- Yang–Mills (2026-12-27). ARGUED, no direct use. First rule out a scale-invariant annular mode before charging gauge-field energy to collars. The planar single-valued Laurent decomposition supplies no such exclusion in four dimensions.
