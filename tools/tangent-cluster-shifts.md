---
name: Threshold-averaged tangent shifts on a polytope
does: Moves a positive-probability event by an approximately prescribed shift while respecting near-saturated constraints and controlling its volume.
use_when: A deterministic smooth shift has bounded energy but violates a few hard contacts.
kind: construction
field: Random surfaces and convex geometry
status: proved
checked: CHECKED by Codex by the projection fixed point, determinant coefficients, segment argument and dimensional cost. Cluster moment bounds taken as hypotheses.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Uniform-real-Lipschitz-surfaces-on-the-triangular-lattice-October-6-2026/paper.pdf §8, tangential vector fields and feasible shifts
found: 2026-12-22
---

## Statement

**PROVED.** On a compact full-dimensional polytope \(P\) with uniform probability, any Lipschitz vector field \(u\) tangent to every facet satisfies
\[
 E\,\operatorname{div}u=0,\qquad E(\operatorname{div}u)^2
 =E\operatorname{tr}((Du)^2)\le E\|Du\|_{\rm HS}^2.
\]
Here the left side of the second identity denotes a second moment.

For the application, use a positive-volume compact height polytope in its free coordinates with edge constraints \(|h_x-h_y|\le1\) and fixed sites or individual walls. On a bounded-degree graph ground all fixed, wall and sign sites and all neighbors outside the prescribed region. Include \(O(n^2)\) vertices with these neighbors, ignoring edges between grounded sites. Let \(f=0\) on ground and outside, \(|f|\le M,\ |\nabla_e f|\le L/n\), \(M,L\) fixed. For fixed \(0<s_0<s_1<s_2<1\), let \(C_s(x)\) be the component using edges of slack \(1-|h_x-h_y|\le s\). Assume \(H_x=|C_{s_2}(x)|\) has uniformly bounded moments of every fixed order. Define \(u_x\) as the uniform average over \(s\in[s_0,s_1]\) of the component average of \(f\), replaced by zero when the component touches ground.

For each fixed \(p_0>0\), all sufficiently large \(n\), every event of probability \(\ge p_0\) has a subset of probability \(\ge p_0/2\) on which \(h\mapsto h+u\) is injective, stays feasible, differs from \(h+f\) by \(O(Ln^{-7/8})\) in sup norm, and has image probability at least a constant independent of \(n\).

## Why it works

**CHECKED.** For any facet its normal velocity is bounded by a constant times slack, by Lipschitz continuity, tangency and expressing a point as a convex combination of vertices. Thus \(I+tu\) maps into \(P\) for small \(|t|\). For \(y\in P\) the contraction \(x\mapsto\Pi_P(y-tu(x))\) has a fixed point. The projection residual \(r=y-tu(x)-x\) is normal, so \(0\ge r\cdot(y-x)=|r|^2\). Hence the map is onto, and it is injective by the Lipschitz bound. Comparing the first two coefficients in \(E\det(I+tDu)=1\) gives the identities.

**PROVED.** Averaging thresholds makes \(u\) continuous piecewise affine. At a contact both endpoint shifts agree. Each merge changes the average by \(O(LH_x/n)\). Differentiating the threshold lengths gives
\[
 |u_x-f_x|\le LH_x/n,\quad
 \|Du\|_{\rm op}\lesssim LH_{\max}^2/n,\quad
 \|Du\|_{\rm HS}^2\lesssim L^2n^{-2}\sum_x H_x^3 .
\]
The last expectation is bounded. Restrict to \(H_{\max}\le n^{1/8}\) and bounded absolute divergence and squared Hilbert–Schmidt norm (both at most \(K\)). Their complement costs at most \(p_0/2\) for suitable \(K,n\). Slack below \(s_0\) is preserved exactly and all other changes are small. A collision of two images forces inputs within \(2Ln^{-7/8}\). Along their segment every \(s_1\)-component fits in an endpoint \(s_2\)-component, so the derivative norm is below one there. This proves injectivity without assuming the good set convex. Finally \(\log\det(I+Du)\ge\operatorname{div}u-\|Du\|_{\rm HS}^2\) for operator norm at most \(1/2\), giving image mass at least \(e^{-2K}p_0/2\).

## Limits

Tangency alone controls infinitesimal volume. The finite move needs the enlarged threshold and moments. A weighted density adds a log-density change. The argument does not start from an arbitrarily rare event at fixed cost.

## Tried on

- **Yang–Mills (2026-12-22) · CHECKED, failed for a direct bulk shift.** At \(O(n^4)\) sites with the same \(1/n\) gradients the displayed cost estimate scales as \(n^2\), even before the Wilson weight. This rules out that estimate as a uniform certificate. No lower bound on the true cost follows.
