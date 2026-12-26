---
name: Variance coordinates for colliding atoms
does: Remove singular mixture weights and factor out variance before optimizing a two-point law.
use_when: An atom of vanishing mass and a pair of merging atoms compete at the same threshold.
kind: algebraic
field: Analytic bifurcation theory
status: proved
checked: CHECKED by Codex by solving for the first moments and the analytic boundary value.
source: https://arxiv.org/pdf/2612.40972v1 — Appendix D.C, (23)–(26), Lemma 16
found: 2026-12-26
---

## Statement

PROVED for a Bregman kernel. CHECKED generalization. Let $K_x(h)$ be measurable in a random parameter $x$, real on the real axis, uniformly bounded and holomorphic on a common disk around zero, with $K_x(0)=1$. Let $H$ have a centered two-point law on $a<0<b$ independent of $x$. Put $u=a+b$, $v=-ab$. For sufficiently small $|u|,\sqrt v$,
$$-E_x\log E_H K_x(H)=v G(u,v)$$
with $G$ analytic near $(0,0)$ and
$$G(u,0)=-E_x\frac{K_x(u)-1-u K'_x(0)}{u^2}.$$
The quotient at zero is interpreted by continuity.

## Why it works

The roots obey $H^2=uH+v$. Thus the moments beginning at order two are $v,uv,(u^2+v)v,\ldots,vP_j$, where $P_0=1,P_1=u,P_j=uP_{j-1}+vP_{j-2}$. On $|u|\le r, |v|\le r^2$, $|P_j|\le(2r)^j$ by induction. Choose $2r$ smaller than a Cauchy radius. Then $E_H K_x=1+v\sum_{j\ge0}P_j[h^{j+2}]K_x(h)$ converges normally and uniformly in $x$. Expand the logarithm near 1. At $v=0$, $P_j=u^j$, proving the formula.

## Limits

The reduction assumes support of size two. In the paper that step uses localization and a strict fourth derivative bound to exclude three maxima. No such localization follows from analyticity alone. A stationary point in the interior must solve $G_u=0$ and $G+vG_v=0$. The paper's higher asymptotic coefficients were not checked.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, no direct use. A two-state ansatz for the transfer spectrum fails the first test unless one can control the contributions of the other levels with multiplicity, uniformly in the cutoff.
