---
name: Ordered flux cuts and absorbing plateaux
does: Turn a return path and separated source weights into a classwise compact absorbing polytope.
use_when: A drift is a signed sum of differences and may vanish along conserved directions.
kind: multiscale
field: Mass-action kinetics
status: proved
checked: CHECKED by Codex by hand for strictness, the uniform minimum and passage between boxes.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Boundedness-and-persistence-of-weakly-reversible-mass-action-systems-September-25-2026/paper.pdf §3.2–3.4 | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-Permanence-in-Weakly-Reversible-Mass-Action-Systems-October-5-2026/permanence.pdf §§3–4
found: 2026-12-22
---

## Statement

**PROVED.** On a finite directed graph suppose each edge has a directed return path, levels $a_v\in\mathbb R$, weights $w_v>0$ and rates $k_e>0$. Suppose $a_u<a_z\Rightarrow w_z\le\delta w_u$ for **all** pairs, $\delta>0$, and $\delta\sum k_e<\min k_e$ for nonempty edge set. Then
$$\sum_{e:u\to v} k_e w_u(a_v-a_u)\ge0,$$
strict if some edge changes level.

For vertices $y\in\mathbb N_0^d$, $d\ge1$, and fixed positive rates, consider $\dot x=f(x)=\sum_{y\to z} k_{yz}x^y(z-y)$ with the same return-path property. Let $S$ span the edge vectors, $c>0$ and $P=(c+S)\cap(0,\infty)^d$. Each initial point in $P$ lies in a compact invariant positive polytope (September). There is also a **common** compact convex invariant subset of $P$ that all these global trajectories enter in finite, individually varying time (October).

## Why it works

Split every edge difference into consecutive level gaps. At each cut with a downward crossing, one return edge crosses upward. Its source weight times its rate exceeds the entire downward flux. The unused cuts contribute zero.

Use [logarithmic slopes](affine-log-slopes.md) on $[-1,1]^d$ with coordinate vectors and all distinct vertex differences. Let $H>0$ be the comparison lower bound, reduced to at most 1. In $B_h=[h,h^{-1}]^d$ each active $r$ gives the graph hypotheses with $a_y=r\cdot y$, $w_y=x^y$, $\delta=h^H$, for small $h$. Thus $r\cdot f\ge0$. Take $h\le h_P<1$ so $\|\log c/\log h\|_\infty<H$. At $c$ every active slope is zero. The maximum plateau $K_h$ contains $c$ and lies inside $B_{\sqrt h}$ since its constant label forces exponent norm below $1/2$ in $B_h$ and convexity forbids escape.

**CHECKED.** A slope in $S^\perp$ has its value at $c$ everywhere on $P$, hence cannot be active below the maximum. Minimize $r\cdot f$ on each nonempty **closed activity set in the whole box** for $r\notin S^\perp$. Finiteness gives a strictly positive lower bound $\eta_h$. The right derivative is the least active derivative, so time to entry from $x$ is at most $(F_h(c)-F_h(x))/\eta_h$ if the trajectory remains in the box. Monotonicity prevents exit from the plateau. Start each point on its own sufficiently small scale plateau, ensuring global existence by compactness. Pass repeatedly to $\min(\sqrt h,h_P)$ using containment in the next box. Finish at $K_{h_P}\cap(c+S)$.

## Limits

The plateaux need no nesting. Neither $\eta_h$ nor the entry time is uniform in scale. Mere inward tangency can leave an orbit forever below the plateau.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, failed as a direct bound. A drift tending to zero along the cutoff sequence can require unbounded physical time. A proposed renormalization flow must exhibit a signed cut with a uniform margin after time rescaling. A reversible abelian surrogate satisfying the same cuts would rule it out as a discriminator.
- ARGUED (2026-12-22) · Untested. For the permanence problem for endotactic networks, try to replace return paths by an upward edge with sufficiently dominant source at every used cut. Open in this test.
