---
name: Support bounds by moving a zero to a cone boundary
does: Convert a one-sided average comparison and a known boundary tangent into a hard lower support bound.
use_when: An unknown nonnegative cost is averaged inside a functional which vanishes on a known singular configuration.
kind: bound
field: Convex analysis and arithmetic geometry
status: conditional
checked: Codex verified the support argument and the optimized derivative inequality
source: https://doi.org/10.5281/zenodo.25652294 paper/main.tex, Edge splitting and a spectral gap, (C)–(G), lines 445–553
found: 2026-12-26
---

## Statement

PROVED under hypotheses. Let $V\ge0$ be continuous on Hermitian matrices, convex along each positive semidefinite direction, equal to a $C^1$ function $F$ on the PSD cone. Let $P\succeq0$ satisfy $V(P)=0$, $P_{yy}>0$. Fix distinct indices $x,y$, their diagonal units $E_x,E_y$, and a Hermitian edge direction $Q$. Suppose for small $h>0$, $0<\tau<P_{yy}$, and a fixed nonnegative finite random cost $Z$,
\[
 V(P)\ \ge\ c(h,\tau)\,\mathbb E V(P-hQ-\tau E_y-h^2 Z E_x/\tau),\qquad c(h,\tau)>0 .
\]
If $DF_P(E_x)=a>0$, $DF_P(E_y)=b>0$ and $DF_P(-Q)=g>0$, then $\operatorname{ess\,inf} Z\ge g^2/(4ab)$. The paper uses $a=b=r\,r!$, $g=2r!$ at a rank-one matrix of size $r+1$, giving $1/r^2$ under its assumptions (A1)–(A5).

## Why it works

CHECKED. The integrand vanishes throughout the support by nonnegativity and continuity, even at a non-atomic lower endpoint $m$. Set $\tau=hs$. For any direction $H$ choose $u>\|H\|$. A supporting line from $P+huI$ in direction $uI-H$ gives
$V(P+hH)\ge F(P+huI)-hDF_{P+huI}(uI-H)=hDF_P(H)+o(h)$.
The zero at $H=-Q-sE_y-(m/s)E_x$ forces $g\le bs+am/s$ for every $s>0$. Taking $s=g/(2b)$ gives the bound.

## Limits

The comparison must hold with an exact zero and the same law at every rescaling. A tiny positive value can hide arbitrarily small mass. Upstream arithmetic assumptions were not verified. The paper explicitly leaves strict improvement open.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, worth testing on the null space of a reflection-positive Gram form, with $Z$ a putative excitation cost. First exhibit a common zero and a comparison with $g>0$ on the vacuum-orthogonal sector. Reject a construction that only sees the vacuum or uses the strictly positive partition function itself. No Wilson comparison found.
- Birch and Swinnerton-Dyer conjecture (2026-12-26) — CITED, the source's joint-volume problem is conditional on its upstream arithmetic framework. This local lemma does not verify that framework.
