---
name: An anisotropy disk from residual second moments
does: Bound every candidate linear chart by the excess energy left after microscopic contributions are removed.
use_when: Different subsequences give different shears but the removed part has computable second moments.
kind: rigidity
field: Planar percolation
status: proved
checked: CHECKED minimizer, conjugations in the derivative and sharp disk algebra (assistant)
source: https://mathpreprints.org/QMZHG.NWCZX/v1.pdf Lemma 2.12 and Theorem 2.13, (2.20)–(2.25), pp. 16–20
found: 2026-12-26
---

## Statement

PROVED, with the moment inputs isolated. Suppose the residual energy in the chart $z\mapsto z+\mu\bar z$ is
$$x(\mu)=a+2\Re(\bar\beta\mu)+b|\mu|^2\ge0\quad(\mu\in\mathbb C),\qquad b>a\ge0.$$
Put $S=a+b$. Then $x(\mu)/(1-|\mu|^2)$ on $|\mu|<1$ has unique minimizer
$$\mu_0=-2\beta/(S+\sqrt{S^2-4|\beta|^2}).$$
Write $c$ for the minimum and $d=c+b-a$. In the minimizing coordinates suppose each candidate distortion $\nu$ with $|\nu|<1$ gives residual complex variables $Q_j$ with the two limiting moments
$$\mathbb E\sum_j Q_j^2\to-(c+d)\nu I,\qquad
\mathbb E\sum_j |Q_j|^2\to(c+d|\nu|^2)I,\quad I>0.$$
Then $|\nu|\le c/d$. In the paper $b-a=\sqrt3$, $I=\int f^2$ and the labels retained have diameter at least a threshold sent to zero **after** the mesh limit.

## Why it works

CHECKED. Nonnegativity gives $|\beta|^2\le ab$, hence $S>2|\beta|$. The conjugate derivative has numerator $\beta+S\mu+\bar\beta\mu^2$, with just the displayed root in the disk. The quotient diverges at its boundary. The triangle inequality on the two moments gives $(1-r)(c-dr)\ge0$ for $r=|\nu|$. Thus zero residual energy at the minimum forces a unique chart.

## Limits

PROVED in the source by first subtracting closed small contours in both moments. CITED bulk transport is essential to the signed moment. I did not verify that input, the scaling limit or the near-critical bootstrap. The disk need not shrink to a point.

## Tried on

- Yang–Mills mass gap (2026-12-26) · ARGUED · No direct use seen. Subtracting local contributions to pressure would need a positive moment and an independently controlled signed moment on the same remainder. Untested.
- Universality of planar percolation (2026-12-26) · ARGUED · Try to force a unique chart for asymmetric periodic graphs. The first test is whether $c=0$ or a new identity cuts down the disk. Open.
