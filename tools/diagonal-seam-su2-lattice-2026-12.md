---
name: Purity from the slow part of an opposite-cut score
does: Bounds a Wilson box defect using one integrated spectral weight on a single path of equal cuts.
use_when: A full heat-bath gap or control of all pairs of weakened steps is too demanding.
kind: decay-and-gaps
field: Statistical mechanics
status: proved
checked: Codex checked the earlier diagonal path and derived the filtered variance budget and 4D rates by hand.
source: https://doi.org/10.5281/zenodo.25687462 §§5.1–5.3, https://doi.org/10.5281/zenodo.25556016 Lemma 4 and the earlier diagonal-seam and heat-cut-filter library entries
found: 2027-01-01
---

## Statement

PROVED in the first paper for a two-parameter sufficient gap in 3D. CHECKED here in 4D. On an even periodic SU(2) Wilson box, $\beta>0$, time $s=2k\ge4$, $N$ spatial sites, all spatial lengths even at least four, put the same multiplier $t\in[0,1]$ on all temporal faces at steps 0 and $k$ only. Write $S_i$ for the sum of $1-\tfrac12\operatorname{tr} U_p$ over the $3N$ faces of step $i$, $F_i=S_i-E_t S_i$. Color positive links by direction and parity of the root coordinate sum. Let $P_c$ redraw simultaneously all links of color $c$ and $B_t=\sum_cP_c/8$. On centered gauge invariants let
\[
 A_\delta=\int_0^1 \|{\bf1}_{(1-\delta,1]}(B_t) F_0\|^2\,dt,\qquad
 r_\delta=\operatorname{sech}((k-1)\,2\operatorname{artanh}\sqrt\delta)
\]
for $0<\delta<1$. Put $D=\beta^2 A_\delta+3\beta N r_\delta$. If $\sqrt D<\pi/2$ then at the original homogeneous coupling
\[
 p_s=2\log Z_s-\log Z_{2s}\le -4\log\cos\sqrt D.
\]
In particular $D\le1/16$ implies $p_s<\log(7/6)$.

## Why it works

CHECKED. The path bound also holds for self-adjoint steps $T_t$ with $T_0$ positive rank one and $T_1=T\ge0$, assuming the sandwiched operators $A_t$ below are continuously differentiable in Hilbert–Schmidt norm with strictly positive pairings. In that general case replace $\sqrt D$ in the conclusion by the integrated speed.

For two separately varying multipliers the partition function is $\operatorname{Tr}(A_t A_u)$ where $A_t=T^{(k-1)/2}T_tT^{(k-1)/2}$ and $T_t$ changes only the temporal coupling of one step. Here $A_t$ as an operator differs from the scalar $A_\delta$ above. Spatial half weights are unchanged. All kernels are differentiable in Hilbert–Schmidt norm by bounded integrands and compactness. Normalizing the operator to unit Hilbert–Schmidt norm gives a path of squared speed $\partial_t\partial_u\log Z(t,u)|_{u=t}=\beta^2\operatorname{Cov}_t(S_0,S_k)\ge0$. At zero the path is a rank-one projector. At one it is $T^k/\sqrt{Z_s}$. Its overlap with the projector is at most $\lambda_0^k/\sqrt{Z_s}$ and at least the cosine of the path length when the latter length is below $\pi/2$. Fourth powers give the assertion since $Z_{2s}\ge\lambda_0^{2s}$.

Put $j=k-1$, $b=1-\delta$. For every polynomial $P$ of degree at most $j$ with $P(1)=1$ the cross covariance equals $\langle F_k,P(B_t)F_0\rangle$. Indeed for any word in the class projections keep only the updates seeing the current support. Within one class links share no face and an update grows the support by at most one in the link adjacency graph. Every kept update is at distance at most $j-1$ from the first support, short of the opposite support by the link midpoint times. Move all kept projections onto $F_k$, which they fix.

Take $P(x)=T_j(2x/b-1)/T_j(2/b-1)$ with Chebyshev polynomial $T_j$. Its modulus is at most $r_\delta$ on $[0,b]$ and at most one on $[b,1]$. The half-period shift commutes with $B_t$, permuting the colors. The low-rate projection norms of both scores therefore agree. Thus
\[
 0\le\operatorname{Cov}_t(S_0,S_k)\le\|{\bf1}_{(b,1]}(B_t)F_0\|^2+r_\delta\operatorname{Var}_t S_0 .
\]
On the diagonal $-\partial_t E_t S_0=\beta(\operatorname{Var}_t S_0+\operatorname{Cov}_t(S_0,S_k))$. At $t=0$ independent Haar crossing links give $E_0 S_0=3N$, while $E_1S_0\ge0$. Integrate and apply Cauchy to the length. Finally $\cos(1/4)\ge31/32$ and $7\cdot31^4>6\cdot32^4$.

## Limits

Only the temporal weights on the two steps vary. The proof works for U(1) as well. It is sufficient and can overcharge boundary movement. $8(I-B_t)$ is a sum of class redraw generators. Its spectral projections need not commute with the single-link generator $\mathcal H_t$.

## Tried on

- Wilson crossing (2027-01-01), CHECKED. For $N=(2s)^3,\ \beta\ge1$, choose $\delta=(\log(192\beta N)/(s-2))^2<1$. Then $3\beta N r_\delta\le1/32$. It suffices that $\beta^2 A_\delta\le1/32$. Alternatively, if $\delta<1/8$, a uniform bound $\operatorname{gap}\mathcal H_t\ge48\delta/(1-8\delta)$ on centered gauge invariants kills the projected term since $8(I-B_t)\succeq\mathcal H_t/(\mathcal H_t+6)$. A failure at the homogeneous endpoint forces more than $1/(32\beta^2)$ integrated squared weight for this choice. Only spatial momentum zero and states accessible to the score enter. No such input is established uniformly in $s$.
