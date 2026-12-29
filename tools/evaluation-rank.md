---
name: Count sections by the rank of their pointwise image
does: Bound sections of an arbitrary subsheaf linearly in its own rank using the slope of a stable ambient sheaf.
use_when: A small subspace of sections lies in a huge bundle whose curvature has a controlled scalar contraction.
kind: counting
field: Complex differential geometry
status: proved
checked: Codex checked the heat time, restriction of the evaluation map, rank loss and the application to an evaluation kernel.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Prescribed-large-volume-charges-on-threefolds-with-trivial-canonical-bundle-September-24-2026/paper.pdf §5, uniform heat estimates and sections of a subsheaf, §6, restriction image
found: 2026-12-26
---

## Statement

**PROVED.** Fix a smooth complex projective threefold polarized by very ample $H$, $h=H^3$. Let $Y$ range over smooth members $S\in|H|$ or smooth complete intersection curves $C=S\cap D$, $D\in|mH|$ with fixed positive integer $m$, in compact smooth families with induced Fubini–Study metrics. Let $G$ be slope-stable torsion-free of positive rank on $Y$ and $J\subset G$ any coherent subsheaf of rank $q$. Use $\mu(G)=Hc_1(G)/(h\operatorname{rk}G)$ on $S$ and $\deg(G)/(mh\operatorname{rk}G)$ on $C$. For $d=\dim_{\mathbb C}Y$,
\[
 h^0(Y,J)\le C q (1+\max(\mu(G),0))^d .
\]
The constant depends on the geometric families, independently of both ranks and the inclusion. The same statement applies with a line-twisted stable dual bundle as ambient sheaf, using its resulting slope.

## Why it works

**PROVED.** The hull $W=G^{**}$ is locally free and stable. On surfaces a potential destabilizer intersects $G$ with unchanged degree and rank. **CITED.** Hermitian–Einstein existence and the Bochner formula give $\Delta |s|^2\le c\mu(G)_+ |s|^2$ on holomorphic sections of $W$ with nonnegative scalar Laplacian. The scalar heat kernel on the compact smooth families is bounded by $C_0 t^{-d}$ for $0<t\le1$ via a uniform Nash inequality.

**CHECKED.** Heat comparison at $t=(1+\mu(G)_+)^{-1}$ gives
$\|\operatorname{ev}_x\|_{\rm op}^2\le C_0 e^c(1+\mu(G)_+)^d$
on $H^0(W)$ with its $L^2$ norm. Restrict this operator to $H^0(J)$ with the induced norm. Its image has dimension at most $q$ almost everywhere. For an orthonormal basis $s_i$ of this subspace,
\[
 h^0(J)=\int_Y\sum_i|s_i(x)|^2
 \le \int_Y q\|\operatorname{ev}_x\|_{\rm op}^2 .
\]
Volume is uniformly bounded. More generally one can integrate a variable image rank times a variable squared operator bound.

**PROVED use.** Intersect a small-rank subsheaf with a filtration having stable factors $G_i$. The resulting subquotients inject into $G_i$. After a fixed twist, summing costs at most a constant times $\operatorname{rk}J+\sum_i\operatorname{rk}(G_i)\mu(G_i)^2$ for $d\le2$. This is why the evaluation kernel in [frobenius-defect](frobenius-defect.md) can have arbitrarily large rank without an additive rank error in the lost sections.

## Limits

A bound on each basis vector separately would reintroduce the dimension being estimated. The operator bound must hold on all combinations. Degenerating families need a new uniform heat bound. The library's power-map-section-count instead exploits self-maps of projective space. The present result applies to subobjects on curves and surfaces of bounded geometry. I did not check the cited metric existence theorem.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, untested.** For the derivative isometry in [coverage](../coverage.md), measure the local rank of the whole band at one site. If evaluation is injective there and all translates have equal rank, the rank is already the unknown count. This gives no saving without a smaller independently controlled observation space.
