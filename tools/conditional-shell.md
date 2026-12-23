---
name: Conditional median bound for a rare event in a thin shell
does: Charge bad local tests against a shell count without assuming independence from shell membership.
use_when: A local redraw changes a level variable little, and paying the exceptional probability over the entire volume loses a power.
kind: concentration
field: Anderson localization
status: proved
checked: Codex checked the conditional comparison and optimized the probability loss in the abstract bound
source: https://hexagonmath.org/2612.05872v1 §3.3, charging unsuccessful local estimates, also h2612.05875v1 appendix on thin shells
found: 2026-12-22
---

## Statement

PROVED (square-root version). For countably many real $D_y$, $T\ge1$, $d\ge1$, let $S_T(w)=\sum_y P(|D_y-T|\le w)$ and $H=\sup_{w\ge w_0}S_T(w)/(w(T+w)^{d-1})<\infty$, $w_0>0$. For each $y$ let $\mathcal F_y$ be the exterior data. Assume $P(B_y\mid\mathcal F_y)\le q\in(0,1]$ and an exterior-measurable $M_y$ with
\[
 P(|D_y-M_y|>ub\mid\mathcal F_y)\le C e^{-cu},\quad
 P(|D_y-M_y|\le b\mid\mathcal F_y)\ge1/2
\]
for $u\ge0$, uniform $b,c>0,C\ge1$. Then for $w\ge w_0$
\[
 \sum_y P(B_y,|D_y-T|\le w)
 \lesssim_{C,c,d}\sqrt q\, H(w+b)(T+w+b)^{d-1}.
\]
In the paper $D$ is a negative log Green entry. A ratio of affine functions in one potential gives exponential tails for a redraw difference, and $m$ redraws give $b=O(m^2)$ via comparison with a conditional median.

## Why it works

CHECKED. Sort the exterior by $j=\lfloor (|M_y-T|-w)_+/b\rfloor$. In class $j$ the joint event costs at most $\min(q,C'e^{-cj})$ (use left limits at atoms), while the shell of width $w+(j+2)b$ has conditional probability at least half. Multiply this larger shell probability by twice the minimum, then sum.

CHECKED refinement. Take $J=\lceil\log(C'/q)/c\rceil$. Group all $j\le J$ together before summing in $y$, using just one enlargement $W=w+(J+2)b$. The remaining classes $J+k$ cost $q e^{-ck}$ times the counts at $W+kb$. This gives $O_{c,d}(q H W(T+W)^{d-1})$ with no extra logarithm in front.

## Limits

A bound on $H$ or absorption is essential. An unconditional small probability does not supply the conditional premise. I did not check the full localization bootstrap.

## Tried on

- Yang–Mills (2026-12-22). CHECKED · One premise works for an actual Wilson action. For $m\ge1$ plaquette-disjoint SU(2) links as in [staple-commutator](staple-commutator.md), let $M_y$ be the minimum of the action $D_y$ over those links with exterior fixed. Then $D_y-M_y$ is the sum of independent losses $t=\kappa(1-x)$. At $\kappa=0$ the loss vanishes. Otherwise its density is a gamma density of shape $3/2$ and rate one, reweighted by the decreasing factor $(1-t/(2\kappa))_+^{1/2}$ and normalized. Its upper tails decrease under this reweighting by the opposite ordering of the weight and any upper-tail indicator. Thus the conditional tail at $v$ is at most $2^{3m/2}e^{-v/2}$ by the exponential moment at $1/2$. Taking $b=6m$ gives both hypotheses with $C=e,c=1$ independently of $\beta$. In particular a loss greater than $6m$ costs at most $e^{-m}$.
- ARGUED · Open for a log ratio of integrated block weights. Check if the numerator and denominator lose their dependence on the same refreshed links after centering, with comparable tails. A pinned exterior that forces the proposed bad event kills the $q$ premise. No shell count or nonabelian separation follows from the loss calculation alone.
