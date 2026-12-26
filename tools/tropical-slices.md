---
name: Tropical face area by two successive upper hulls
does: Integrate a bounded affine dominance cell in a two-variable maximum using hull differences and endpoint evaluations.
use_when: A max of affine functions depends on parameters and the order of breakpoints changes between regimes.
kind: computation-to-proof
field: Tropical geometry and supersymmetric gauge theory
status: proved
checked: Codex checked the chord replacement, zero-width ties and hinge integral by hand.
source: https://arxiv.org/pdf/2612.40539#page=13 Eqs. (2.22)–(2.25), (2.39)–(2.51), PDF pp. 13–17
found: 2026-12-26
---

## Statement

**PROVED** for the geometric step, with univariate factorization CITED in (2.22). Write \(F(s,v)=\max_{0\le i\le m}\{is+P_i(v)\}\), with each \(P_i=\max_j(c_{ij}+jv)\) over a nonempty finite set of integer slopes, one term per slope. Pick an interior column \(0<k<m\) and one of its terms \(j\) whose closed dominance cell in the plane is bounded. Put \(I=\{v:P_k(v)=c_{kj}+jv\}\). For each fixed \(v\) let \(H_i\) be the maximum of \(P_i\) and all chords between bracketing points \((l,P_l),(r,P_r)\) evaluated at \(i\). Then the area is
\[
 \int_I(2H_k-H_{k-1}-H_{k+1})\,dv .
\]
Empty or point intervals yield zero.

## Why it works

**CHECKED.** A chord adds a convex combination of existing affine values, so it leaves the maximum unchanged. In the concave list \(H\), consecutive breaks \(H_{i-1}-H_i\) are ordered. Their spacing gives the slice length. A raised coefficient lies on a straight segment, so the original missing cell also receives zero area.

For evaluation, each \(H_i\) is a max of affine terms with rational slopes. Multiply by a common denominator, absorb the smallest slope into a linear term and fill missing intermediate integers by upper hull interpolation. If the resulting hull heights are \(b_0,\ldots,b_q\), its maximum equals \(b_q+\sum_{l=1}^q\max(v,b_{l-1}-b_l)\) by matching successive slopes. Integrate each hinge at the endpoints using \(cv+(v-c)_+^2/2\) for \(\max(v,c)\). Undo scaling.

## Limits

For an infinite endpoint truncate all terms together and cancel before taking the limit. Expanding all chords can be expensive. The identification with a magnetic period needs the cycle and phase-variation hypotheses of (2.47). It has not been checked here.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, failed as a direct estimate. Four-dimensional Wilson log partition functions involve a log integral. The tropical envelope misses the entropy of tied sectors. Even doubling an identical contribution shifts a log by \(\log 2\), already far above the defect tolerance unless it cancels across volumes.
