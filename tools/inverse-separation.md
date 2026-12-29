---
name: Separating repeated matrix images by finite inverse directions
does: Turns a finite list of limiting inverse directions into an indefinite form positive on all repeated structured images.
use_when: Unbounded factors may approach a forbidden output even when no finite factor produces it.
kind: construction
field: Real algebraic geometry
status: proved
checked: Codex checked the incidence count, inverse limit and sign by hand
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Hyperbolicity-Cones-Without-Semidefinite-Lifts-October-5-2026/nonliftable-hyperbolicity.pdf §§3–4, Finite inverse limits and Separation from Hankel images
found: 2026-12-26
---

## Statement

**PROVED** for the paper's Hankel space. **CHECKED** abstract form of §4. Let $\mathcal H$ be a real linear subspace of symmetric operators on $H=\mathbb R^h$, and $W\subset H$ of dimension $1\le d<h$. Assume the following nonzero limits, modulo scalar, form a finite set. Take $Y_n\in\mathcal H$ with $d$ eigenvalues bounded away from zero in modulus, corresponding subspace tending to $W$, all remaining eigenvalues tending to zero. Take limits of $(P_W Y_n|_W)^{-1}$ whenever defined and convergent.

For $N>10h^2$ there exist a unit $w\in W^N$ with components spanning $W$ and a $(dN-1)$-plane $U\subset w^\perp$ projecting isomorphically onto $W^N\cap w^\perp$, with
\[
w\notin\overline{\{(I_N\otimes Y)u:Y\in\mathcal H,\ u\in U\}}.
\]
Hence some symmetric $g$ has $w^Tgw=-1$ while $U^T(I_N\otimes Y)g(I_N\otimes Y)U\succeq0$ for every such $Y$ (use a basis matrix for $U$).

## Why it works

Choose $w$ avoiding each quadric $\sum_i w_i^TCw_i=0$ from the list. Choose $U$ generically among complements to $(W^\perp)^N$ in $w^\perp$. Exclude nonzero $u\in U$ with $P_F u_i=C_F P_F w_i$ for any $j$-plane $F$, $j>d$, and symmetric $C_F$. The parameters cost at most $4h^2$ dimensions, the tuple costs $(h-j)N$ and incidence with a plane containing it costs $(h-d)N$ in codimension. **CHECKED** the deficit is $(j-d)N-4h^2>0$.

If images approach $w$, normalize inputs to unit norm by scaling $Y_n$ and pass to convergent inputs and eigenframes, allowing infinite eigenvalue limits. The nonvanishing spectral subspace limits to $F\supset W$. Projected inputs there are reciprocal eigenvalue limits applied to $w$, with zero on divergent directions. Thus $F=W$ by the exclusion. The reciprocal operator $C$ is nonzero by injectivity of the projection of $U$. It is the compressed inverse limit since projected large eigenframes converge to an orthogonal matrix and the omitted block is $o(1)$ against bounded inverses. Now $0=\langle u,w\rangle=\sum w_i^TCw_i$, impossible. Compactness on the sphere gives $\|P_{w^\perp}z\|\ge\delta\|z\|$ on images. Use $g=\delta^{-2}P_{w^\perp}-ww^T$.

## Limits

Finiteness is substantive. For $h=36,d=20$ the paper gets it by correcting rank, removing translations and scale, and avoiding both the frontier and positive-dimensional fibers of a 185-dimensional normalized family. See [tangent-rank](tangent-rank.md) for a different witness for the seed. The separation gives no explicit $\delta$.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use seen. A finite list of inverse directions for an unbounded family of blocks would already require control over the soft modes.
