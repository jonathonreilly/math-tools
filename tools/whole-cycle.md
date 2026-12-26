---
name: Project a whole cycle before isolating a chart
does: Get compactness of weighted densities on rough rectifiable pieces without any boundary estimate for the pieces.
use_when: Integration by parts works globally while charts have unbounded multiplicity or irregular edges.
kind: local-to-global
field: Metric currents and analysis
status: proved
checked: CHECKED by Codex by recovering the projected determinant, the cutoff error and the tail bound. Closability of the chart differential taken as input.
source: [Chart mass and metric](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Sharp-integral-fillings-in-CAT%280%29-spaces-September-23-2026/build/sections/02-currents.tex) · [Compact inclusion](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Sharp-integral-fillings-in-CAT%280%29-spaces-September-23-2026/build/sections/05-minimizer.tex#L209-L379)
found: 2026-12-22
---

## Statement

PROVED · In the paper's setting let $A$ be an integral $n$-cycle on compact CAT(0) $Y$, $\mu=\|A\|$. Use disjoint bi-Lipschitz charts $\phi_i:E_i\subset\mathbb R^n\to Z_i$ covering $\mu$ almost everywhere with signed integer weights $\theta_i$, mass density $|\theta_i|J_i$ and induced Euclidean metric differential. For functions Lipschitz on $Y$, a uniform $L^2(\mu)$ bound on $u$ and on its chart gradient $Du$ gives relative compactness in $L^1(\mu)$. If the same family is bounded in $L^p(\mu)$ for some $p>2$, it is relatively compact in $L^2$. This extends to the graph completion if the higher norm is bounded by the graph norm.

## Why it works

Extend the inverse coordinates on one chart to a Lipschitz $F:Y\to\mathbb R^n$. For fixed Lipschitz $\chi$ project the signed measure
$$
\lambda_{u,\chi}(h)=A((h\circ F)\chi u,F^1,\ldots,F^n).
$$
Its mass is bounded. Inserting $h\circ F$ in differential row $l$ gives $\lambda_{u,\chi}(\partial_l h)$ by repeated-row cancellation. Integrate by parts on the **whole** cycle. This costs at most $C_F\|h\|_\infty\int |D(\chi u)|\,d\mu$, uniformly for fixed $\chi$. Hence translations by $w$ cost $O_\chi(|w|)$ in total variation. Mollification on the fixed compact support now proves precompactness.

Only now approximate $\mathbf1_{Z_i}$ by Lipschitz cutoffs in $L^2$. The total variation error is at most $\prod_l\operatorname{Lip}(F^l)\|u\|_2\|\chi-\mathbf1_{Z_i}\|_2$. The isolated projected density is $\mathbf1_{E_i}\theta_i(u\circ\phi_i)$. Total variation of a difference therefore controls the chart $L^1$ difference up to $\operatorname{Lip}(\phi_i)^n$ since $J_i$ has that upper bound. Diagonalize, bounding the omitted tail by $\|u\|_2\sqrt{\mu(\text{tail})}$, then interpolate.

## Limits

The current, weights and charts are fixed. No uniform bound on the cutoff derivatives is needed. Taking the sharp chart cutoff before integrating by parts would require exactly such control. With a nonzero boundary there is an extra trace term.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED · Diagnostic only. Test projection to a fixed physical set of coordinates and estimate total variation under translation. Growing dimension leaves the recovery of the omitted variables unsupported. Fixed-coordinate marginals can all be constant along an orthogonal sequence, so this alone cannot prove compactness of the transfer operator.
