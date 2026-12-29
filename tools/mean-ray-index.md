---
name: Averaging lifted ray indices to retain one period
does: A law of simple arcs yields a real coordinate with unit monodromy, controlled energy and a prescribed positive boundary derivative.
use_when: A distinguished hole must carry one period without paying its own oscillation in a flux inequality.
kind: bound
field: Geometric function theory
status: proved
checked: CHECKED by Codex for rotational improvement, boundary normalization and centering the secondary hole terms
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Koebes-Circle-Domain-Conjecture-September-23-2026/build/sections/06-streams.tex#L112-L352 (§ A stream coordinate) | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Koebes-Circle-Domain-Conjecture-September-23-2026/build/sections/06-streams.tex#L418-L495 (§ Stokes estimate) | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Koebes-Circle-Domain-Conjecture-September-23-2026/build/sections/06-streams.tex#L601-L666 (§ Local exclusion of a bad pair)
found: 2026-12-26
---

## Statement

**PROVED, analytic part.** Collapse the complementary components of a sphere domain $G$ to a totally disconnected compact set $B$ in a quotient sphere. Let $U$ be a Jordan disk there with smooth boundary $C\subset G$ and $b\in B\cap U$. A probability $\eta$ is supported on a compact family in the uniform topology of parametrized simple arcs in $\overline U$ from $C$ to $b$ otherwise in $U\setminus\{b\}$. Assume finite physical arclength in $G$ a.s., with mean occupation $g\,da$ there for $g\in L^2$ in the spherical metric. Let $m(s)$ be the probability of visiting $s\in B$, with $m\in\ell^2(B)$.

On the cyclic cover of $\overline U\setminus\{b\}$ over the domain portion there is a continuous locally Sobolev function $v$ increasing by one under positive deck translation. Its boundary differential on a lift of $C$ is the start distribution $\beta$, its cluster width at $s\ne b$ in a local lift is $\le m(s)$, and $\|dv\|_{2,G\cap U}\le\sqrt2\|g\|_2$. The paper also treats compatibility with earlier tests under extra generic level hypotheses. Those are unnecessary for these analytic assertions.

## Why it works

**PROVED.** Identify the cover topologically with $\mathbb R\times[0,\infty)$ using turns and negative log radius. A ray from $(a,0)$, $0\le a<1$, and its integer translates are disjoint, with nested right sides. Off the rays let $J$ be the greatest translate index whose right side contains the point. Compactness and injectivity uniformly bound the angles seen up to any finite depth. Each fixed physical point is hit with probability zero by the logarithmic point test in [four-arc-crossing](four-arc-crossing.md). Thus $v=\mathbb E J$ is continuous by dominated convergence. At any other dust point at most one translated ray passes through its lift, so the oscillation there costs at most one hit per sample.

**CHECKED.** At the boundary $J(x,0)=\lfloor x-a\rfloor$ a.s., so its expected increment on an interval is exactly the mean number of translated starts inside. This gives $\beta$ with total mass one per turn. An increment along a projected simple segment is bounded by the number of ray crossings. In a physical conformal chart with metric $\lambda|dz|$, curve coarea bounds the expected counts on a.e. parallel segment by $\int\lambda g\,ds_{\rm Eucl}$. The paper uses horizontal and vertical lines.

**CHECKED, refinement by hand.** Repeat this segment inequality for a countable dense set of directions on smaller rectangles. For each direction absolute continuity on lines identifies its derivative with the directional component of the same weak gradient. Discard the countable union of exceptional plane sets. Taking the supremum over directions gives $|dv|_{\rm sph}\le g$ a.e. and replaces $\sqrt2$ by $1$. This uses physical rotations only, with no differentiability of the topological cover chart.

## Limits

**PROVED.** In a finite target contained within radius $L$ inside a smooth outer curve $C'$ with disjoint circular holes, let $du$ be a smooth closed differential of finite energy with period one around the distinguished disk $D$, zero around all others. Suppose a primitive on each other collar has limiting oscillation at most $A_T$ at the hole of radius $r_T$. Then
$$
 \left|\int_{C'}\operatorname{dist}(w,D)\,du\right|
 \le\sqrt\pi L\|du\|_2+2\pi\sum_{T\ne D}r_T A_T .
$$
**CHECKED.** Stokes on offset circles costs only the offset times the period at $D$. At each other offset subtract the midrange of the primitive and integrate by parts against the distance, whose tangential derivative is bounded by one. This improves $2\pi$ to $\pi$ in the sum. A lower bound from starts separated from $D$ then excludes a protrusion when the energy and other oscillations vanish. Passing to finite targets needs the paper's smoothing and transfer argument. I did not audit all its compatibility or selection steps.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, no direct use.** Period winding suggests a twist test but one twist misses neutral excited pairs. Project onto a pair of identical neutral boundary channels first. If the winding response is zero there, it cannot bound the whole trace.
