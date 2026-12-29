---
name: Connectivity of many-block homogeneous constraints
does: Turn connected nonzero fibers of a linear system into a highly connected smooth punctured cone for its block sums.
use_when: Several homogeneous equations must hold simultaneously and singularities need not be isolated.
kind: local-to-global
field: Algebraic topology
status: proved
checked: Codex · Checked the join cover, homology ranges and the meridian criterion. The sheaf and Lefschetz theorems are imported.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Commuting-Division-Coefficient-Forms-and-the-Artinian-Eisenbud-Green-Harris-Conjecture-September-23-2026/paper.pdf §4, both results
found: 2026-12-27
---

## Statement

PROVED · Let $U$ be a complex vector space of dimension $r\ge3$, $W\subset\mathrm{Sym}^b U^\vee$, $s=\dim W$, $b\ge2$. Assume every nonzero $w\in W$ has some multiplicity-one irreducible factor. For $h\ge2$, $M\ge2h+4s+10$, let
$$
Y=\{(x_1,\ldots,x_M):\sum_i w(x_i)=0\text{ for all }w\in W\},\qquad X=\mathbb P(Y).
$$
Then $X$ is an integral complete intersection of codimension $s$, with singular locus of codimension at least $c=M-2s+1$ in $X$. The nonzero cone over $X_{\rm sm}$, also its unit link, is $(M+2h)$-connected. For $s=0$ use the ordinary sphere.

CHECKED · Over $\mathbb C$ the same proof works if for each nonzero $w$ the gcd of its factor multiplicities is one. Meridians around the components act on the cyclic cover $w=1$ by the corresponding powers of a generator. They act transitively since that gcd is one. This is the only use of a simple factor in the complex argument.

## Why it works

PROVED · The level $f(x)+g(y)=1$ is a homotopy pushout. On $\Re f<2/3$ take a continuous root of $1-f$ and contract the $x$ part, obtaining the level of $g$. On $\Re f>1/3$ interchange roles. The overlap has both levels times a strip and the maps become projections. Thus the level of a sum is the join. For $M$ connected factors its reduced integral homology vanishes through $2M-2$.

In the complement of $Y$ adjoin $[w]$ giving nonzero evaluation. This adds contractible affine fibers. Projection to the punctured $\mathcal O(1)$ over $\mathbb P(W)$ now has the above levels as fibers. CITED · Proper-support base change, Leray and duality identify complement homology with that of $S^{2s-1}$ through $2M-2$. Indeed the top compact-support row is constant by orientation, the next possible row lies $2M-1$ lower and the base has real dimension $2s$. This bypasses any local-triviality assumption.

CHECKED · Defective Jacobian rank forces all blocks into the critical set of one $[w]$, costing at least $M-(s-1)$ ambient dimensions. Subtract $s$ for the codimension inside $Y$. For $j\le M+2h$, complement degree $2s+j-1$ is in range and $j\le2c-2$ allows removal of the singular set and origin by compact supports. Duality gives the desired homology. Connected smooth locus and generic smoothness of the complete intersection give integrality. CITED · Quasi-projective Lefschetz down to a smooth complete-intersection surface gives simply connected base. The circle bundle has cyclic fundamental group, killed by vanishing first homology. Apply Hurewicz.

## Limits

The homology-to-homotopy step needs the fundamental group argument. I did not audit the external Lefschetz and sheaf theorems. Disconnected levels invalidate the join estimate, as for $w=x_1^b$.

## Tried on

- Equivariant families of indices (2026-12-27) — PROVED use in §7.1. The last extra degree gives a relative homotopy between lifts.
- Yang–Mills (2026-12-27) — ARGUED, no quantitative use seen. A connected unit circle with probability concentrated in two separated wells can have arbitrarily small Poincaré gap. Put the transitions of a sign test in the low-density arcs.
