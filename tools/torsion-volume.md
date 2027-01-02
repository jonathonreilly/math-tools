---
name: Rayleigh test from the volume rank of torsion
does: Use cubic monotonicity of integrated tails to bound the first Dirichlet eigenvalue from above.
use_when: Level flux equals superlevel volume and a third flux moment is controlled.
kind: bound
field: Spectral geometry
status: proved
checked: CHECKED the energy identities, endpoints and constant by hand.
source: https://arxiv.org/pdf/2612.37164v1 §2.2, pp. 8–11, Eqs. (2.14)–(2.22)
found: 2026-12-28
---

## Statement

PROVED. On a bounded convex domain $\Omega\subset\mathbb R^n$, $n\ge2$, let $u$ solve $-\Delta u=1$ with zero boundary data. For $0\le t\le M=\max u$ put $V(t)=|\{u>t\}|/|\Omega|$, $T(t)=\int(u-t)_+$. Then $T(t)>T(0)V(t)^3$ for $0<t<M$. Set
$$\phi(t)=\int_0^t\frac{\sin(\pi V(s)/2)}{V(s)}\,ds$$
with limiting integrand $\pi/2$. The Rayleigh quotient of $\phi(u)$ is below $\pi^2|\Omega|/(12T(0))$, hence so is $\lambda_1$.

## Why it works

Test the equation on $\{u>t\}$ by $|\nabla u|^2+2(u-t)$. The positive interior contribution is twice the integral of $|\nabla u|^3$ times outward level curvature, so $\int_{u=t}|\nabla u|^3<3T(t)$. Cauchy on the level flux $|\Omega|V$ and coarea give $|\Omega| V^2<-3TV'$. Thus $(T/V^3)'>0$ since $T'=-|\Omega|V$.

CHECKED. Trial energy $E=\int_0^M(-T')\phi'^2$ exceeds $3T(0)\int_0^1\sin^2(\pi s/2)ds=3T(0)/2$ by parts since $\phi'^2$ increases. Alternatively $V\phi'=\sin(\pi V/2)$ gives $E=(\pi/2)\int_\Omega\phi(u)\cos(\pi V(u)/2)$. The rank $V(u)$ is uniform, so $E^2\le(\pi^2|\Omega|/8)\|\phi(u)\|_2^2$. Dividing by $E$ explains why a lower energy bound helps.

## Limits

Requires the continuous rank law and strict flux inequality. The interval has equality. I did not check the cited convexity theorems or sharpness sequences.

## Tried on

- Yang–Mills mass gap (2026-12-28) — ARGUED. This gives upper tests, in the wrong direction for proving a gap. No appropriate torsion observable seen.
