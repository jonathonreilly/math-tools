---
name: Recovering the intrinsic tangent norm from volume
does: Upgrade equality of Hausdorff and coefficient volumes to simultaneous recovery of all directional speeds almost everywhere.
use_when: A measurable elliptic tensor gives only a one-sided bound on its intrinsic infinitesimal distance.
kind: rigidity
field: Metric geometry and Dirichlet forms
status: proved
checked: Reader checked duality, null sets and strict volume separation by hand
source: https://arxiv.org/pdf/2612.40798 Theorem 1.3, §2 and Lemmas 4.1–4.7, pp. 19–24
found: 2026-12-26
---

## Statement

PROVED. On $\mathbb R^n$, $n\ge2$, take measurable symmetric $L^{-1}I\le A\le LI$ almost everywhere for finite $L>1$. Define
$$d(x,y)=\sup_f |f(x)-f(y)|,\quad f\in\mathrm{Lip}_{loc},\quad |A^{1/2}Df|\le1\text{ a.e.}$$
The following are equivalent.

1. Normalized Hausdorff measure for $d$ equals $(\det A)^{-1/2}dx$ as measures (Euclidean normalization).
2. At almost every $x$, $d(x,x+rv)/r\to |A(x)^{-1/2}v|$ uniformly over $|v|=1$ as $r\downarrow0$.
3. For each Lipschitz $u$, $\limsup_{y\to x}|u(y)-u(x)|/d(x,y)=|A(x)^{1/2}Du(x)|$ almost everywhere.

## Why it works

CITED. Embed by $x\mapsto d(x,\cdot)-d(0,\cdot)$ into bounded functions. Kirchheim metric differentiation and area give a tangent norm $N$ and volume density $\omega_n/|B_N|$, where $\omega_n$ is Euclidean unit volume. The imported lower bound on pointwise slope applied to rational linear functions gives $N^*(\xi)\ge|A^{1/2}\xi|$ on one common full-measure set by continuity.

CHECKED. Duality gives $A^{1/2}B_2\subseteq B_N$. Equal densities make these balls equal in volume. A strict radial discrepancy admits a rescaled point strictly in the larger ball and strictly outside the smaller closed ball, hence an open patch of positive volume. This forces equality. Uniformity follows by the common Lipschitz constant and finite nets. At differentiability points the slope is $N^*(Du)$, so rational linear tests also give the reverse implication.

## Limits

Equal determinants without nesting allow different ellipsoids. The slope null set for general $u$ can depend on $u$. I did not rebuild the imported theorems or the manifold localization.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No direct use. Partition mass is not tangent-ball volume. Even a local metric identification would leave long-range correlations uncontrolled.
