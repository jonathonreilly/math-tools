---
name: Planar extension of a saturated scalar potential
does: Keep a norming head fixed while turning deep edge response into a transverse squared gain.
use_when: A scalar potential touches its cap and the perturbation need only see edges beyond the first exit.
kind: construction
field: Banach space geometry
status: proved
checked: CHECKED by Codex by bounding the speed of the extension and checking the first exit.
source: [Free root and planar perturbation](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Midpoint-convexity-from-bounded-tree-potentials-and-path-costs-September-27-2026/build/sections/freeroot.tex#L1-L211)
found: 2026-12-22
---

## Statement

PROVED · On the infinite countable word tree let $N(x)=\sup_b\sum_{v\ne o}x_v(b_v-b_{v^-})$ for finite real edge weights. Here $v^-$ is the parent, $|b_v|\le1$ including the free root, and $\sum_{w^-=v}(b_w-b_v)^2\le1$ at every vertex. For unit $x,y$ respectively inside and outside a finite ancestral subtree containing the root, $0<t<1$,
$$
\max_\pm N(x\pm ty)\ge\sqrt{1+t^2/576}.
$$

## Why it works

Freeze a norming head $b$ at exits. If some admissible test sees absolute pairing at least $1/2$ on the first exits alone, their sum of sibling Euclidean norms is at least $1/2$. Choose a common endpoint sign for which the groups of increments pointing inward retain at least $1/4$ of total response (absolute lower bound). Scale the head by $1-h^2$, put jumps of sibling norm $h$ proportional to the selected signed weights, and freeze below. The budget is $(1-h^2)^2+h^2\le1$. At $h=t/8$ gain $t^2/64$.

Otherwise choose admissible $c$ pairing above $5/6$ with $y$. Deep edges supply more than $1/3$. On the head put $B=(b,0)$. Below and including each exit $r$, set $u=b_{r^-}$, $z=(c_v-c_r)/8$, $B_v=(u\sqrt{1-z^2},z)$. The exit jump is zero. Norms are at most one and squared speed in $c_v$ is at most $1/60$, so every scalar unit projection is admissible. The vector pairing sends $x$ to $(1,0)$ and $y$ to a vector with vertical coordinate above $1/24$. Average the two squared lengths.

## Limits

The planar map erases first exits, hence the separate case. The proof uses the same attachment value for every child in the deeper subtree and a quadratic budget on siblings.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED No direct use seen. A matrix version must preserve all admissibility constraints under scalar projection. The same real construction would also apply to an abelian test.
