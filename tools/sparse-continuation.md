---
name: Unique continuation from sparse exponential approximants
does: Propagate an open zero set to all real space even if exponential approximation holds only on a subsequence.
use_when: Fourier truncations satisfy type bounds but estimates are unavailable between good cutoffs.
kind: rigidity
field: Approximation theory
status: proved
checked: CHECKED by Codex. Checked the loss converting local integrals to suprema and the radius gain with a fixed rate.
source: https://hexagonmath.org/2612.09658v1 §4, uniqueness property before the two-time estimate.
found: 2026-12-28
---

## Statement

PROVED. For an arbitrary sequence $M\to\infty$, let $B_M$ be holomorphic on one fixed tube about $\mathbb R^d$, bounded on each compact $K$ therein by $C_K e^{C_K M}$. On every real compact assume $\|B_M-f\|_{L^p(K)}\le C_K e^{-c_K M}$ with $c_K>0$, $0<p<\infty$, and $\|\nabla B_M\|_\infty\le C_K(1+M)^{C_K}$ there. If $f$ vanishes a.e. on an open ball it vanishes a.e. everywhere. For continuous $f$ and locally uniform exponential approximation omit the gradient condition.

## Why it works

CHECKED. If the maximal zero radius $R$ about that center is finite, work inside a fixed compact containing the radius $R+1$ ball. For any $R/2<r<R$ a value of size $m$ persists at half size on radius $\min(R-r,m/(1+\|\nabla B_M\|_\infty))/2$. Integrating gives a uniform exponential rate $c=pc_K/[2(p+d)]$ on the smaller ball, with prefactor depending on $r$.

Along each outward line from its boundary choose fixed $h<R/2$ small enough for the complex disk of radius $2h$. On $[-h,h]$ truncate Taylor at $\lceil AM\rceil$ with $A\log2>C_0+c$, where $C_0$ bounds the growth exponent on all these disks. The error is $O(e^{-cM})$. The polynomial's bound on $[-h,0]$ propagates to $t>0$ with multiplier $\exp(\lceil AM\rceil\operatorname{arcosh}(1+2t/h))$ by the exterior disk map. Choose $\delta\le h$ with $A\operatorname{arcosh}(1+2\delta/h)<c/2$. This gain is independent of $r$, contradicting maximality.

## Limits

ARGUED. Shrinking tubes or rates tending to zero defeat the uniform radius gain. No consecutive cutoffs or convergence on complex neighborhoods required. I did not check the exceptional-time covering or the many-body limit.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, open only for proving an exact identity in a fixed number of translation or source variables. First test uniform tube width and an open set of exact limiting zeros. A small nonzero pressure defect supplies neither.
