---
name: Paying for overlaps by a decreasing trace
does: Sum local losses under arbitrarily many overlaps while preserving a fixed fraction of a changing reserve.
use_when: Each modification reduces a bounded trace and the quantity funding it can rise or fall.
kind: multiscale
field: Geometric analysis
status: proved
checked: CHECKED by Codex for telescoping, rescaling and the trace change. The local graph PDE and cutoff proof were not fully checked.
source: [Local stretching lemma](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Spectral-scalar-curvature-and-uniform-Urysohn-width-October-5-2026/build/sections/stretching.tex#L16-L46) · [Curvature balance](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Spectral-scalar-curvature-and-uniform-Urysohn-width-October-5-2026/build/sections/stretching.tex#L390-L510) · [One round and restoration](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Spectral-scalar-curvature-and-uniform-Urysohn-width-October-5-2026/build/sections/assembly.tex) · [Positive drift iteration](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Positive-scalar-curvature-and-uniform-codimension-two-width-September-23-2026/build/sections/stretching-rounds.tex#L19-L85)
found: 2026-12-22
---

## Statement

PROVED · Pointwise let $D_0\ge c+V_0$, $V_j\ge0$, $n=Q_0\ge Q_1\ge\cdots\ge0$. Suppose $d_j\ge0$, $\sum d_j\le\delta$, $(n+1)\delta<1$ and
$$
D_{j+1}\ge D_j+(V_{j+1}-V_j)_+
-[\delta(Q_j-Q_{j+1})+d_j]V_{j+1}.
$$
Then $D_j\ge c+[1-\delta(n-Q_j)-\sum_{i<j}d_i]V_j\ge c+[1-(n+1)\delta]V_j$.

**Source realization.** On a connected smooth boundaryless $n$-manifold, $n\ge4$, $0<\delta<\min(1/10,1/(n+1))$, there are $W\ge1,T\ge10$ depending only on $n,\delta$. Let $h_0$ be smooth complete and $t_0$ smooth real. Take finitely or countably many nonempty compact $A_i$ and nonempty closed $B_i$ with $h_0$-distance at least $W$, whose open $W$-neighborhoods of $A_i$ lie in locally finite compact $K_i$ and avoid $B_i$. With $D=\mathrm{Scal}_h+2\Delta_h t-|dt|_h^2$, $V=t^2+T^2$, the initial bound above allows smooth increases of metric and drift supported in the $K_i$, achieving all separations at least $1.004W$ and retaining $D\ge c+(1-(n+1)\delta)V$.

## Why it works

Freeze the round's reference metric. Use $Q=\mathrm{tr}(h^{-1}h_0)$. At a stretch by factor $1/l$ in a current unit direction $e$ the inverse loses $(1-l^2)e\otimes e$, so the price measures actual change, irrespective of the number of balls. The local lemma obtains the displayed inequality by a pressure equation, completing the curvature squares and suppressing the modification at small slopes. For the accumulated coefficient $0\le a\le1$ use $v_+\ge av$ even when the new drift moves toward zero. This proves the induction. Local finiteness gives eventual local constancy. Rescaling the next working metric by $1/1.004^2$ restores the reserve when $1.004^2(1-(n+1)\delta)\ge1$.

## Limits

Freezing the reference through the round is essential. The estimate fails with the plain signed difference when $a<1$ and $V$ drops. Countably many steps require a separate limiting argument without local finiteness.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED Open as bookkeeping for overlapping block estimates. Test whether each error is proportional to loss in a *fixed*, cutoff-uniform trace of conditional boundary data. Counting all link directions makes $n$ diverge. Even a successful telescoping argument needs a Wilson-specific local gain.
