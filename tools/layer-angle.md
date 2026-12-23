---
name: Schur complement and two commuting layers of projections
does: Bound the angle of two entire layers using pairwise angles and the graph of noncommutation.
use_when: A sum of projection losses is accessible but a product of all the projections must contract.
kind: decay-and-gaps
field: Representation theory
status: proved
checked: CHECKED by Codex by a range argument and a separate count of the eigencomponents charged to each vertex.
source: [113 · several subgroups, parts a–c](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000113-aes-like-t-wise-independence/tex/angles.tex#L30-L45) [114 · large penalty proof](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000114-t-wise-independence-linear-rounds/tex/angles.tex#L24-L35)
found: 2026-12-22
---

## Statement

**PROVED** for fixed-space projections of subgroups. **CHECKED** the following projection formulation. Let $P_u$ be finitely many orthogonal projections on a finite-dimensional Hilbert space. Write $P_A$ for projection onto the intersection of their ranges over $A$, $D_u=I-P_u$, and $F=P_{I\cup J}$ for disjoint index sets $I,J$. Take symmetric bounds
$\|P_uP_v-P_{\{u,v\}}\|\le e_{uv}<1$ for distinct indices. Let $G$ have diagonal one and off-diagonal $-e_{uv}$. If $G>0$, then for $P_Ig=g$, $Fg=0$,
$$
\sum_{v\in J}\|D_vg\|^2\ge
\lambda_{\min}(G_{JJ}-G_{JI}G_{II}^{-1}G_{IJ})\|g\|^2 .
$$
For a singleton $J=\{v\}$ this gives $\|P_vP_I-F\|^2\le e^\top G_{II}^{-1}e$ with $e=(e_{uv})_{u\in I}$.

If each layer commutes internally, set $e_{uv}=0$ on commuting pairs, $N(v)$ the noncommuting neighbors, and
$$
m=\max_{u\in I}\sum_{v\in N(u)}\sum_{w\in N(v)}e_{wv}^2.
$$
Then $\|P_JP_I-F\|^2\le m$. One can interchange layers and take the smaller bound. Maximum degree $d$ and uniform bound $e$ cost at most $d^2e^2$ irrespective of layer size.

## Why it works

**CHECKED.** On each two-projection plane the complementary lines have the same acute angle. Their cross term is bounded below by $-e_{uv}\|D_uf\|\|D_vf\|$. The intersection of the complementary spaces contributes positively. Solve $\sum D_uf=g$, possible because the kernel is the range of $F$. Thus $\|g\|^2\ge y^\top Gy$ for $y_u=\|D_uf\|$. Minimize over $y_I$, then pair the equation with $g$ using only $J$ and Cauchy–Schwarz. This proves the first display.

Suppose $m<1$. Rowwise Cauchy–Schwarz gives $\|G_{JI}\|^2\le m$, so the Schur complement is at least $(1-m)I$. Split a $J$-fixed unit vector $f\perp\operatorname{ran} F$ into simultaneous $I$ components $f_Z$, where exactly the projections indexed by $Z$ kill that component. Write $g=f_\varnothing$. For each $v\in J$ first apply all its nonneighbors in $I$. The resulting vector $s$ is still $v$-fixed. Applying the neighbors now gives $g$. The singleton bound for those neighbors gives squared cosine at most $c_v^2=\sum_{w\in N(v)}e_{wv}^2$. On each two-line plane $\|D_vg\|\le c_v\|s-g\|$. Hence
$$
\|D_vg\|^2\le c_v^2\sum_{\varnothing\ne Z\subseteq N(v)}\|f_Z\|^2 .
$$
Charge each nonempty $Z$ to any one of its vertices. Summation gives $(1-m)\|g\|^2\le m(1-\|g\|^2)$. This last charge avoids a factor equal to the number of projections.

## Limits

An almost common direction must be treated using the actual intersection. Dropping an exact invariant can give a spurious gap. If $m\ge1$ the layer estimate says nothing. For two lines with cosine $c$ it is exact. In infinite dimensions the displayed range argument needs closed range or an approximation.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** Try two families of disjoint thick conditional redraws with overlapping interiors across the layers. Test a single adjacent pair on gauge-invariant functions first. A common holonomy measurable on both sides belongs to the intersection. A nearly preserved one outside it forces a large $e_{uv}$. Uniform pairs on a regular degree-$d$ overlap graph must beat $1/d$ for this numerical test. Check for a separate comparison to physical time before scaling up. An update gap alone does not give the torus trace.
- **ARGUED · spectral gaps of frustration-free spin systems.** Test whether blocking the local terms of a two-dimensional parent Hamiltonian into two commuting families makes $m<1$. Plaquettes with many neighbors can fail this before the spectral question is settled.
