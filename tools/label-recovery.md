---
name: One reference law per label for a purity upper bound
does: Complete a coarse coincidence test by bounding average midpoint reconstruction error.
use_when: One trial law per label is tractable even when the optimal channel is unknown.
kind: bound
field: Information theory
status: proved
checked: Scan author derived the classical bound and rare-record example
source: 2612.34883 [George, Berta and Tomamichel, Theorem 1.1](https://arxiv.org/pdf/2612.34883#page=6) [2026-12-22 L241–265](../reports/arxiv-scan-2026-12-22-astra63.md#L241-L265) [2026-12-22 L449–453](../reports/arxiv-scan-2026-12-22-astra63.md#L449-L453)
found: 2026-12-22
---

## Statement

Let $x\sim r$ have a finite label $A=A(x)$ with positive masses $r_i$ and a measurable family of midpoint densities $p_x$ against a common reference. Put $K(x,x')=(\int\sqrt{p_xp_{x'}})^2$, $P=E_{r\otimes r}K>0$, $h=-\log P$, $H_A=P^{-1}\sum_i E_{r\otimes r}[K1_{\{A=A'=i\}}]/r_i$ as in [the doubled-kernel setup](label-purity.md). For arbitrary midpoint probability densities $\nu_i$ define $d=E_r[1-\operatorname{Aff}(p_x,\nu_A)^2]$, $J=E_rD_{\rm KL}(p_x\Vert\nu_A)$ in nats. Then $\log H_A\le h\le\log H_A-2\log(1-d)\le\log H_A+2J$.

## Why it works

Test each conditional mean of rank-one square-root projectors on $\sqrt{\nu_i}$. Hilbert–Schmidt Cauchy–Schwarz and Jensen give $PH_A\ge(1-d)^2\ge e^{-2J}$. The mixture $E[p_x|i]$ minimizes $J$ at conditional mutual information. The best squared affinity in a bin is the top eigenvalue of its mean projector by kernel nonnegativity.

## Limits

For a deterministic midpoint with mass $1-\epsilon$ on one symbol and $\epsilon$ split among $m$ others, the dominant symbol alone gives $d=\epsilon$ while optimal $J$ includes $\epsilon\log m$. This is the scan's classical argument. The upstream quantum result uses a purification norm and base-two units.

## Tried on

- Yang–Mills mass gap (2026-12-22): Open. With $\log H_A\le0.01$, target $d\le1-\exp[-(0.01-\log H_A)/2]$. Any measured midpoint deficit is a lower test for the chosen trial. Passing a partial measurement is insufficient.
