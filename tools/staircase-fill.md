---
name: Simultaneous extension by shifted staircases and a common metric
does: Random level grids permit rank-one fillings and arbitrarily small total Dirichlet energy outside a prescribed core.
use_when: Several scalar tests must survive the same planar completion and their pairwise boundary images have area zero.
kind: construction
field: Conformal geometry
status: proved
checked: CHECKED by Codex for the two expectation bounds and optimal metric density
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Koebes-Circle-Domain-Conjecture-September-23-2026/build/sections/01-topology.tex#L225-L339 (§ on level compatibility) | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Koebes-Circle-Domain-Conjecture-September-23-2026/build/sections/02-transfer.tex#L28-L404 (§ Finite transfer) | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Koebes-Circle-Domain-Conjecture-September-23-2026/build/sections/06-streams.tex#L856-L920 (§ Retained scalar tests)
found: 2026-12-26
---

## Statement

**PROVED, scalar version.** Let $G$ be a domain in the Riemann sphere containing infinity and $\{|z|\ge R\}$ for $R>0$. Collapse each complementary component to one point to obtain the quotient sphere $X=G\cup B$. Let $u_1,\ldots,u_m$ be continuous real functions on $X$, smooth on $G$ with finite Dirichlet integrals, such that $(u_i,u_j)(B)$ has planar area zero for every distinct pair.

For any $\epsilon_n\downarrow0$ there are finite bordered genus-zero completions $Q_n$ with smooth metrics equal to the spherical metric near nested smooth cores $K_n$ exhausting $G$, normalized conformal maps $f_n:Q_n^\circ\to\Omega_n$ onto finite circle domains ($f_n(z)=z+O(1/z)$), and smooth real $v_{i,n}$ there with
$$
 v_{i,n}\circ f_n=u_i\text{ near }K_n,\qquad
 \sum_i\int_{\Omega_n\setminus f_n(K_n)}|\nabla v_{i,n}|^2<\epsilon_n^2,\quad
 \sum_T A_{i,n}(T)^2<\epsilon_n^2 .
$$
Here $A_{i,n}(T)$ bounds the width of the cluster interval at each round hole $T$, separately for each $i$. All holes lie in $|w|<5R$. A subsequence converges on compact subsets of $G$ to a normalized univalent map onto a circle domain. The paper uses additional selection arguments for that last conclusion.

## Why it works

**PROVED.** On the tail use independent uniform shifts of a mesh $h=1/N$ and smooth increasing staircases $P_i$ equal to a constant between narrow transition bands, with $P_i(x+h)=P_i(x)+h$, $|P_i(x)-x|\le h$, $\mathbb E P_i'=1$. Join with a common smooth cutoff $\chi$ zero near the core and one off a larger compact set. Write
$$
 d\tilde u_i=q_i\,du_i+r_i\,d\chi,\quad q_i=1-\chi+\chi P_i'(u_i),\quad r_i=P_i(u_i)-u_i.
$$

**CHECKED.** The expected sum of absolute pair wedges off the core is bounded by the original sum there plus $(m-1)h\sum_i\int|d\chi|\,|du_i|$. Expand the wedges, use $d\chi\wedge d\chi=0$ and $\mathbb E q_i q_j=1$ for $i\ne j$. First choose a large core, then small $h$. This bound survives shrinking the transition widths even when the individual squared derivatives explode.

**PROVED.** For scalar tests, pair nullity ensures that no two distinct grids meet at a dust point almost surely. Use disjoint small disks whose collars miss all except possibly one grid. Freeze the grids before narrowing the bands, using Fatou on wedge cost. Fill inactive coordinates constantly and extend the possible remaining one by a cutoff. The joint differential has rank at most one on the fillings. In the general construction selected holes stay open. If countably many flagged points carry cluster widths $\le a_i(s)$ with $a_i\in\ell^2$, reserve points hit by two grids and a prescribed finite set $F$. For their count $J$,
$$
 h^2\mathbb E J\le h^2|F|+\sum_{i<j}\sum_s\min(h,a_i(s))\min(h,a_j(s))=o(1).
$$
**CHECKED.** This follows by independent shifts and summable domination by $a_i a_j$. A per-hole excess $4h$ then costs at most $4h\sqrt J$ in norm on a good choice. The general filling step also requires the ordered compatibility condition in the source.

**CHECKED.** In a spherical orthonormal frame put $A=\sum d\tilde u_i\otimes d\tilde u_i$. For every positive metric $g$,
$$
 \operatorname{tr}(g^{-1}A)\sqrt{\det g}\ \ge\ 2\sqrt{\det A}
 =2\left(\sum_{i<j}|d\tilde u_i\wedge d\tilde u_j|^2\right)^{1/2}.
$$
Apply arithmetic–geometric mean to $g^{-1/2}Ag^{-1/2}$. The metrics $A+\tau I$ attain the infimum in the limit, including at rank one. On the fixed smooth compact pieces dominated convergence applies. Interpolate in a thin collar only after fixing $\tau$.

## Limits

There is no uniform ellipticity as $\tau\to0$. Finite uniformization is **CITED**. I did not independently verify the general topological disk selection or the diagonal convergence. The four-arc and stream arguments handle limit components that could otherwise grow beyond the retained holes.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, failed for variable metrics.** The Wilson weights are fixed. A rank-one differential of nonzero size still costs energy in a uniformly equivalent metric. Only the independent-grid bound on mixed errors remains a candidate for a fixed-measure approximation. Test whether the error is a sum of mixed products or includes same-grid squares.
