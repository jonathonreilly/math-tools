---
name: Common-reference rounding from a wide triangle
does: Find a region with few boundary edges and correlate its uncertain signs through one vertex without increasing their marginal error much.
use_when: Edge lengths are nearly zero, one half or one and adjacent edge signs have a joint Gram relaxation.
kind: local-to-global
field: Approximation algorithms
status: proved
checked: CHECKED separation, boundary and marginal estimates including corner cases by hand. Did not run the computer-assisted LP inequalities or certify the global approximation ratio.
source: https://arxiv.org/pdf/2612.40007 §5.1 (5.4), §§6.1–6.3, Lemmas 6.1–6.4, pp. 23–28
found: 2026-12-26
---

## Statement

PROVED, local portion. On a finite complete graph take lengths $x_e\in[0,1]$, real unit vectors $s_e$, and one $x_T$ per triangle satisfying in every ordering
$$\|s_e-s_f\|^2=4(x_g-x_T),\qquad 0\le x_T\le x_e+x_f-x_g.$$
Take $\eta=10^{-16}$ and $\gamma=4\sqrt\eta$ (the estimates below use only these tolerances). In a signed input call positive edges within $\eta$ of zero or $1/2$ short or middle respectively, negative ones within $\eta$ of one far, and the rest bad. Self-pairs are short. For an all-middle triangle $T$ whose largest vector distance exceeds $20\gamma$, let $B$ contain vertices with any bad edge to $T$. Let $S$ consist of vertices outside $B$ with a middle edge to $T$.

Every middle edge exiting $S$ ends in $B$. Each member has two middle edges to $T$ with vectors separated by $>8\gamma$. Thus $|S|$ is at most twice the median middle degree of the corners. Choose one corner $a$. Assign short signs $+$, far signs $-$ and middle signs $\sigma_e=\mathrm{sgn}\langle g,s_e\rangle$ with one standard Gaussian $g$. On middle edges inside $S$ use $H_{uv}=\sigma_{ua}\sigma_{va}$. Each has probability at most $1/2+\eta$ of being negative. Every all-middle triangle there now has positive sign product.

## Why it works

CHECKED. With two middle sides a short third makes their vectors $\gamma$-close, a far third makes them $\gamma$-close after negation. All-middle vector distances differ by at most $\sqrt{8\eta}\le\gamma$. A short side forces the other two nonbad sides to have the same type by the metric inequalities.

A single middle neighbor would force two far edges and put two corner vectors within $2\gamma$, impossible. With two middle neighbors, compare to the two vectors at the remaining corner, with a common sign. With three, distances all at most $8\gamma$ would put two original vectors within $18\gamma$ via their common incident vector to the new vertex. Corners already have the required pair. A vertex outside $S\cup B$ has only far edges to $T$, so a middle edge entering from $S$ would collapse its separated pair. Two lowest-degree corners meet every member by a middle edge.

For a middle $uv$, if both reference edges are middle their inner product is at least $-2\eta$, hence separation probability at most $\arccos(-2\eta)/\pi\le1/2+\eta$. One random sign gives half, two deterministic ones must both be far. Products around triangles telescope.

## Limits

The guarantee concerns a single common reference. Overlaps need a selection rule. The paper charges middle edges between references and the middle degrees of unassigned nodes in one potential. The signing alone is not a partition.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. A sign synchronization test could expose inconsistent center choices. Kill it if the Gram identities require treating a plaquette holonomy as a product of vertex signs. That would force trivial loop products before estimating them. No physical gap bound seen.
