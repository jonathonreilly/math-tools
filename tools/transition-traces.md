---
name: Detecting interfaces by translated averages
does: Extract a limiting circle sample avoiding two colors, or cover their smoothed overlap by disks of vanishing total radius.
use_when: A measurable partition has no perimeter bound but a smoothing kernel gains half a derivative.
kind: local-to-global
field: Geometric measure theory
status: proved
checked: Codex verified the critical little-o multiplier, the order of choosing scales and the covering cost.
source: https://github.com/openai/math/blob/25d68c071b/preprints/The-Euclidean-plane-is-not-five-colorable-September-23-2026/paper.pdf §6, avoiding trace, §7, missing-edge overlap
found: 2026-12-26
---

## Statement

PROVED. For a finite measurable coloring of the plane excluding monochromatic unit pairs for almost every position and unit direction, let $a_i$ be the indicators. Fix $x$ and $i\ne j$. For a ball $B$ let $D(B,h)$ be the area of roots in $B$ whose colors at $q,q+h$ are $i,j$ in either order.

If every ball centered at $x$ has $\limsup_{h\to0}D(B,h)/|h|>0$, there are centers tending to $x$ whose unit circle indicators have a weak-* limit in $L^\infty(S^1)$ with both components zero. Otherwise there is a ball $B$ about $x$ such that in each ball compactly inside $B$ and for any fixed $\alpha>0$, points where both radius-$\epsilon$ disk averages exceed $\alpha$ can be covered by finitely many open disks with total radius $o(1)$ as $\epsilon\downarrow0$.

## Why it works

PROVED. Cut off indicators on a fixed enlargement. With normalized circle average $S$, Fourier decay $|\widehat\sigma(\xi)|\lesssim(1+|\xi|)^{-1/2}$ and Plancherel give $\|S(a_i-a_i(\cdot+h))\|_{L^2(B)}=o(\sqrt{|h|})$. Indeed the squared multiplier divided by $|h|$ is bounded by a constant times $\min(|h|^2|\xi|^2,1)/(|h|(1+|\xi|))$, uniformly bounded and tending to zero pointwise. On a transition each root's circle excludes its own color a.e. Cauchy–Schwarz on transition area $\ge c_B|h|$ makes the first circle's combined mass $o(1)$. Fix each ball before choosing its displacement.

In the other branch average two independent disk shifts. Their difference is at most $2\epsilon$ and $D(B,h)=o(|h|)$, so the integrated product inside a smaller ball is $o(\epsilon)$.

## Limits

CHECKED. Disk averages have Lipschitz constant $O(1/\epsilon)$ by symmetric difference. On each grid square of side $c_\alpha\epsilon$ hitting the bad set both averages stay above $\alpha/2$ for sufficiently small fixed $c_\alpha$. Thus $N\epsilon^2=o(\epsilon)$ and circumscribed open disks of radius the side length suffice. An $O(\epsilon)$ estimate alone would only bound the cost. No classification of the resulting cycles was checked here.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. A family of cutoff-dependent indicators can concentrate its Fourier mass near $1/|h|$. Test $g_h(x)=g(x)e^{ix_1/|h|}$ before using dominated convergence uniformly. The single-function argument supplies no such uniformity.
