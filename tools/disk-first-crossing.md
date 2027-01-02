---
name: All-scale disks from one-sided derivative control
does: Upgrades good disks at a null sequence of conformal scales to a disk at every sufficiently small radius.
use_when: Inverse branches shrink nonmonotonically and uniform domains for their inverse maps are unavailable.
kind: local-to-global
field: Complex dynamics
status: proved
checked: CHECKED by the reader for the direction of the derivative bound and the first-crossing constant.
source: https://github.com/elliotglazer/mlc-audit/blob/242eef79a65955d26c7975f92cfb57486daa4030/manuscript/parameters.pdf Volume III chapter III.15 B3 and B5–B7, PDF pp. 109, 112–113
found: 2026-12-26
---

## Statement

PROVED (geometric step). Let univalent maps $\Phi_n$ on the unit disk fix zero and shrink uniformly to zero. Suppose $\Phi_{n+1}\circ h_n=\Phi_n$ as germs at zero with $h_n(0)=0$ and $|h'_n(0)|\le U$, $U\ge1$. Take $F$ a quasiconformal embedding near zero, $c=F(0)$. For all late $n$, let $\overline D(\alpha_n,t_n)$ lie in $D(0,1/2)$, $0<m\le|\alpha_n|$, $|\alpha_n|/t_n\le A$. Assume their $F\Phi_n$ images lie in a specified open set. Use a common distortion function $L\ge1$ for $F$ on a smaller neighborhood and $F\Phi_n$ on $D(0,1/2)$, so distance ratios $\le u$ from one point map to ratios $\le L(u)$. Every sufficiently small $D(c,r)$ then contains an open disk of the specified set of radius at least
\[
r/[2L(8U/m)L(A)] .
\]

## Why it works

CHECKED. Write $y_n=\Phi_n(\alpha_n)$ and $d_n=|F(y_n)-c|$. CITED Koebe estimates give $(m/4)|\Phi'_n(0)|\le|y_n|\le2|\Phi'_n(0)|$. Hence $d_n\le L(8U/m)d_{n+1}$. Compare zero with every boundary point from the marked centre under $F\Phi_n$. The image contains the disk about $F(y_n)$ of radius $d_n/L(A)$. At the first late $2d_n\le r$ the preceding value exceeds $r$, as $r$ is below the starting value. This gives both containment and the claimed size.

## Limits

The threshold radius can depend on the initial chart. Losing the bound in the direction $d_{n-1}/d_n$ leaves gaps between scales. Bounded-combinatorics compactness and the separate satellite barriers were not verified in full. For zero area, a sequence of holes already excludes a density point.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Untested as a scale-selection argument. Check whether good physical radii have a uniform one-sided ratio and each witness covers an interval, including its endpoint. The scalar seed already accepts infinitely many cutoffs at a fixed radius. This lemma cannot turn cutoff-dependent radii into that premise.
