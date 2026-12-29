---
name: Nested Delsarte bounds on a continuous cube
does: Bound a sum of packing counts at several radii by certifying cumulative kernels at first joint appearance.
use_when: Separated sets grow as the radius shrinks and separate bounds waste the nesting.
kind: multiscale
field: Discrete geometry
status: proved
checked: CHECKED the kernel telescoping and the extremal two-coordinate variation by hand. Numerical tour certificates not checked.
source: https://github.com/lfalive/math-papers/blob/25dc1ff66065e4825174b8f8cdf7b82e1fd06e08/paper/cube-tours/paper.pdf pp. 7, 14, (11)–(12), Lemma 2
found: 2026-12-28
---

## Statement

PROVED. Let $Y_1\subseteq\cdots\subseteq Y_m$ be nonempty finite subsets of $[0,1]^d$, separated in $Y_i$ by Euclidean distances $>\sqrt d\,t_i$, where $1\ge t_0>\cdots>t_m>0$. Put $G_i(p)=\sum_{j=0}^d c_{ij} e_j(1-2p)$ with elementary symmetric functions $e_0=1,e_j$, $c_{m+1,j}=0$, $\Delta c_{ij}=c_{ij}-c_{i+1,j}\ge0$, $A_i=\Delta c_{i0}>0$. Require $G_i(p)\le0$ on the cube when $\|p\|^2\ge dt_i^2$. Set $B_i=\sum_{j>0}\binom dj\Delta c_{ij}$, $h_i=t_{i-1}^d-t_i^d$. Then
\[
\sum_i h_i(|Y_i|-2)_+\le\sum_i\max_{n\in\mathbb N,\ n\ge1}\{h_i(n-2)_++nB_i-n(n-1)A_i\}.
\]

## Why it works

CHECKED. Set $p_j=x_j+y_j-2x_jy_j\ge|x_j-y_j|$. Each monomial in $1-2p$ separates as a product of identical features at $x,y$. Sum $G_i-G_{i+1}$ over ordered pairs of layer $i$ to obtain at least $A_i|Y_i|^2$. The diagonal costs at most $A_i+B_i$ each. Every off-diagonal pair telescopes from its first common layer $r$ to $G_r\le0$. Rearrange and maximize.

For the continuous sign test check vertices and boundary points with all fractional coordinates equal. At a maximizer minimizing their number, a free fractional coordinate forces the sphere constraint tight by affinity. For distinct fractional $a,b$ write $A+B(a+b)+Cab$. On their circle a maximum implies $C\le0,\ B+C(a+b)=0$. Increasing $a$ alone gives $-Ca\le0$, hence $B=C=0$. Setting $a=1$ contradicts minimality. With $k$ ones and $f$ fractional entries the latter thus equal $\sqrt{(dt_i^2-k)/f}$.

## Limits

ARGUED. The cumulative kernel needs the sign condition. Differences need positive coefficients but need no off-diagonal sign. Non-nested cohorts spoil the cancellation.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · Untested. Search for nested spectral projectors at one cutoff with positive kernel increments. Stop if a pair can leave and re-enter or if the only available sign comes from assuming the desired spectral separation.
- Sharp power-cost tours in lower dimensions (2026-12-28) · ARGUED. Try the same joint optimization for the remaining dimensions, testing first whether its allowance leaves room for two long edges.
