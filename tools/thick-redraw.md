---
name: Three-space bound on one predictor return
does: Bound a small projection by the surviving fraction of one larger prediction.
use_when: A conditional redraw fixes a central prediction and propagates the larger one only a known distance.
kind: bound
field: Hilbert space geometry
status: proved
checked: Scan author checked by a second two-vector derivation and two binary-chain tests
source: [2026-12-19 L354–389](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-19-astra63.md#L354-L389)
found: 2026-12-19
---

## Statement

Let $b_0,b_R,b_{2R}$ be projections of one unit vector onto nested spaces with squared norms $x,y,z$. An orthogonal projection $A$ fixes the unit vector and $b_0$, with $Ab_R$ in the largest space. If $y>0$ and $d=\|Ab_R\|^2/y$, then $x\le z[d/(2-d)]^2$. If $y=0$, $x=0$.

## Why it works

Project $Ab_R$ on $b_0,b_{2R}-b_0$ to get $dy\ge x+(y-x)^2/(z-x)$. AM–GM gives $d\ge2\sqrt x/(\sqrt z+\sqrt x)$ with ties direct. For independent conditional window laws symmetrized to $\nu_i$, write $s_i=(d\mu_i-d\mu_i')/(d\mu_i+d\mu_i')$ under swap. A separately odd predictor has conditional mean $\int b_Rs_1s_2d\nu_1d\nu_2$.

## Limits

Replacing this signed integral by Cauchy–Schwarz can fail. For $\lceil q^{-3R}\rceil$ independent binary chains of correlation $0<q<1$ and period $10R$, local assignment becomes nearly certain while $h\sim2q^{7R}$.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. In [pairing windows](pairing-projection.md) retain centers and exterior from distance $2R$, $8R<D$, redraw intervening bridges. $d\le1/6$ implies $h\le\log(121/120)$. At $D=10R,q^R=1/32$ each swap likelihood ratio is below two, so $d\le1/81$.
