---
name: Paying for inverse adjoint frames on a tree
does: Cancel a product of singular inverse Gram determinants and bound the cost per selected edge independently of the surrounding graph.
use_when: Two transported axes give a covariant frame almost everywhere, but the inverse has a logarithmically divergent second moment.
kind: bound
field: Invariant theory and SU(2) harmonic analysis, local derivation
status: conditional
checked: CHECKED by Codex by deleting selected factors, computing the exact radial ratios and testing divergence at the next power. Lean checks the one-edge arithmetic.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Constructible-tame-Hecke-eigensheaves-in-positive-characteristic-October-5-2026/constructible-tame-hecke-eigensheaves-positive-characteristic.pdf §6, equivariant frames | https://github.com/openai/math/blob/25d68c071b/preprints/Rationality-of-the-Canonical-Unramified-Arthur-Filtration-September-24-2026/paper.pdf §6, density cancellation. Both are inspiration only. Local proof and ../work/Frames.lean
found: 2026-12-26
---

## Statement

**CHECKED here.** Take a finite connected loopless graph, any rooted spanning tree and fixed rotations $R_e$ between endpoint frames. Order children before parents. Orient all edges from earlier to later and give each vertex's outgoing edges degrees $2,4,8,\ldots$ with degree two reserved for its edge to its parent. Let $s_v$ be the total incident degree, incoming and outgoing. At each vertex write $u_v=\operatorname{Im}U_v=r_v x_v$ for a Haar SU(2) quaternion, $x_v$ a unit vector. Use independent Haar probability at the vertices and the nonnegative weight
$$W=\prod_v \frac{r_v^{s_v}}{\rho_{s_v}}\ \cdot\prod_{e=(v,w)}(1-P_{\ell_e}(x_v\cdot R_e x_w)),\qquad
\rho_{2k}=2^{-2k-1}\binom{2k+2}{k+1},$$
with $\ell_e$ the edge degree and $P_\ell(1)=1$ the Legendre normalization. This has integral one.

For an edge put $a=u_v$, $b=R_e u_w$, $A_e=[a,b,a\times b]$ and $d_e=\det A_e=|a\times b|^2$. For **any subset** $F$ of the tree edges, let $h_v$ count its incidences at $v$. Then
$$\mathbb E_{\rm Haar}\left[W\prod_{e\in F}d_e^{-1}\right]
=(3/2)^{|F|}\prod_v\frac{\rho_{s_v-2h_v}}{\rho_{s_v}}
\ \le\ (8/3)^{|F|}.$$
The inequality still holds replacing each $d_e^{-1}$ by the squared Euclidean norm of **any one row** of $A_e^{-1}$. All singular sets are Haar null. The canceled product has a continuous representative.

## Why it works

**CHECKED.** For each selected edge,
$$r_v^2r_w^2(1-P_2(x_v\cdot R_e x_w))=\tfrac32 d_e.$$
Delete these factors first. At the earliest remaining vertex, each nonconstant term in the angular expansion has a largest selected degree greater than the sum of the lower degrees. Spherical harmonic orthogonality integrates it to zero. Missing degrees cause no problem. Repeating over vertices leaves just the radial powers. Haar gives $\mathbb E r_v^s=\rho_s$ by the sine integral on $S^3$. Each lost incidence costs $\rho_{s-2}/\rho_s=(s+2)/(s+1)\le4/3$ at even $s\ge2$. Two incidences and $3/2$ give $8/3$. A single isolated edge attains equality.

The three dual rows have squared norms $|b|^2/d_e, |a|^2/d_e,1/d_e$ by the cross-product formula. Under a common rotation $A_e$ is left multiplied by that rotation. Thus the three rows recover invariant coordinates of a vector transforming the same way. [Frames.lean](../work/Frames.lean) checks the cancellation, a dual-row identity and the radial cost after clearing denominators. The Haar integral and the graph induction use the separate argument in [edge-harmonics](edge-harmonics.md).

## Limits

**CHECKED sharp obstruction.** For one edge under unweighted Haar, $\mathbb E d_e^{-1}=\infty$ already on radii at least $1/2$, since the dot product of independent directions is uniform on $[-1,1]$ and $\int_{-1}^1 (1-t^2)^{-1}dt=\infty$. The inserted measure has $\mathbb E_W d_e^{-2}=\infty$ by the cancellation above. There is no uniform frame, nor a free second use of the same inverse factor. The bound grows exponentially in the number of charged edges.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED finite-volume comparison, ARGUED use open. On a periodic SU(2) Wilson box with normalized Haar links, $\beta\ge0$, all sides at least four, take a spatial spanning tree of the $N$ temporal lines of length $n$ and spatial transporters at time zero. Put $K=4+6\beta$, $\delta=(3\pi e/4)^2K^3(1-3/(2K))^{n-4}\le1/2$. Write $\mathbb E_W$ for Wilson probability reweighted by $W$ and renormalized. For every nonnegative integrable spatial observable $f$,
  $$\mathbb E_W\left[f\prod_{e\in F} d_e^{-1}\right]\le e^{4N\delta}(8/3)^{|F|}\mathbb E_W f.$$
  Replace the lines by Haar integrals one at a time in the numerator and denominator using the CITED conditional density bound of library line-holonomy, part 1. The ratio costs at most $((1+\delta)/(1-\delta))^N$. The Haar computation holds at every fixed spatial configuration. The same calculation applies to row norms squared. In particular for spatial vector fields $z_e$ it bounds $\mathbb E_W\prod_{e\in F}|(A_e^{-1}z_e)_{i_e}|^2$ by $e^{4N\delta}(8/3)^{|F|}\mathbb E_W\prod_{e\in F}|z_e|^2$ whenever the last product is integrable. Try one adjoint boundary coordinate per selected tree edge in an actual mixed transfer term. Reject if it requires a fourth moment on the same edge or if its decay cannot pay $(8/3)^{|F|}$. The fields in the mixed term may depend on the very lines being removed, in which case this inequality for spatial $f$ does not apply. No estimate for the full pressure follows.
