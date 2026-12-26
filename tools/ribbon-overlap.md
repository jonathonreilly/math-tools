---
name: Loss of path affinity under fixed center-twist extensions
does: Use a parity obstruction on a cylinder to force asymptotic singularity of every fixed left and right link rotation implementing opposite boundary twists.
use_when: A proposed lower bound on endpoint overlap comes from shifting all interior links by predetermined group elements.
kind: counterexample
field: Discrete topology and lattice gauge theory
status: conditional
checked: CHECKED by Codex by hand. Lean checks the cyclic sign propagation and two scalar implications in work/Ribbon.lean.
source: https://arxiv.org/pdf/2612.41061v1 — §3.1, Lemmas 8–11 (grid lifting idea only). Local theorem for the shifted bridges of sector-bridge.md
found: 2026-12-26
---

## Statement

CHECKED here. This obstruction combines propagation of a local consistency rule, as in the grid paper, with the shifted-path test in [sector-bridge](sector-bridge.md). Neither source paper asserts the gauge result.

On a square-grid cylinder of circumference $n\ge3$ and height $k\ge1$, orient the links and use inverses for reversed links. They may belong to a larger lattice. Let $\mu$ be **any** probability law of SU(2) links invariant under independent vertex gauge transformations, including at the boundary. Write $\tau(q)=\tfrac12\mathrm{Re\,tr}(q)$, $U_p$ for the ordered plaquette holonomy and $\eta=\max_p E_\mu(1-\tau(U_p))$ over cylinder faces. Take a deterministic transformation
$$
(TU)_e=Q_{v,e}U_eQ_{w,e}^{-1},\qquad e=(v,w)
$$
with fixed SU(2) matrices at link ends. On the two boundary circles require that each link be multiplied by a specified central sign for **all** input fields, with opposite products of the signs around the two circles.

For $0<\epsilon\le1/3$ the Hellinger affinity satisfies
$$
\operatorname{Aff}(\mu,T_*\mu)\le
\frac{\sqrt{2\eta}}{\epsilon}
+\sqrt{16\epsilon^2+18\eta}.
$$
This tends to zero uniformly in the size, depth and matrices as $\eta\to0$ by choosing $\epsilon=\eta^{1/4}$ for small positive $\eta$, and taking $\epsilon\downarrow0$ for $\eta=0$.

## Why it works

**Find one face before sampling the field.** Use unit quaternions with Euclidean chordal distance. Each corner of a face at $v$ inserts $C=Q_{v,e}^{-1}Q_{v,e'}$ between the incident links in cyclic order. Reversing the order inverts $C$. If some corner has $|\operatorname{Im} C|\ge1/4$, select a face there. Otherwise each corner has a unique sign $s$ with $|C-s|<1/3$, since $|\tau C|>\sqrt{15}/4$. Select a face whose four signs multiply to $-1$.

To justify the second selection, at an interior vertex multiply the four corner ratios in order around the vertex, inverting as necessary. They telescope to $1$. Their signs have product $+1$ since the chordal error is less than $4/3<2$. At each boundary vertex the two ratios telescope to the ratio of the two boundary tags. Each boundary tag is itself central, since $Q U R^{-1}=\pm U$ for all $U$ forces $R=\pm Q$ and $Q$ central. The two signs therefore multiply to that exact ratio. Multiplying over vertices leaves the product of the prescribed link signs on both circles, which is $-1$. Hence some face has negative sign product. [Lean](../work/2026-12-25/b13/Ribbon.lean) and axioms check propagation for arbitrary finite rows from the face and vertex equalities, and the scalar distance bounds.

**Test the chosen face.** Let $E=\{|1-U_p|\le\epsilon\}$. Markov gives $\mu(E^c)\le2\eta/\epsilon^2$. In the first case independently gauge the selected vertex by a Haar element before applying $T$. By cyclically ordering the trace this replaces just its one corner by a uniform conjugate. For fixed ungauged field this conjugate lies uniformly on a two-sphere of radius $R=|\operatorname{Im} C|\ge1/4$ in a three-dimensional affine plane. The remaining factors act isometrically. Intersection with a ball of radius $\epsilon$ lies in a cap of chord radius $2\epsilon$ about any point in that intersection. Its relative area is at most $\min(1,\epsilon^2/R^2)$. Thus $(T_*\mu)(E)\le16\epsilon^2$.

In the second case cyclically start the transformed product at an original link, so all four insertions are visible. Replacing them by signs changes the product by less than $4/3$ and yields $-U_p$. If $|1-U_p|\le1/3$ then the transformed product cannot also be within $1/3$ of $1$, since $|1-(-1)|=2$. Hence $(T_*\mu)(E)\le18\eta$. In either case split the affinity over $E,E^c$ and use Cauchy–Schwarz on both parts.

**Check the small-plaquette premise.** For a periodic four-dimensional Wilson box with each side at least three, $V$ sites, Haar probability per link and action $\beta\sum_p(1-\tau U_p)$, let $b>0$ be the Haar mass of a neighborhood of $1$ so small that every face made of links in it has deficit at most $\alpha$. Write $f(\beta)=\log Z$. Restricting all links to the neighborhood gives $f\ge4V\log b-6V\beta\alpha$. Convexity and $f(0)=0$ yield $-f'(\beta)/V\le6\alpha+4|\log b|/\beta$. Translation invariance and nonnegativity bound each orientation's mean deficit by this sum. First fix arbitrarily small $\alpha$, then let $\beta$ grow. The bound survives every fixed-slab marginal limit in the time direction. This adapts the library's seam-frames.md §6 argument to unequal periods.

## Limits

The face may depend on the matrices but must be chosen independently of the field. This excludes neither field-dependent couplings nor a calculation after interior integration. Projecting to the endpoints can increase affinity. The obstruction uses all boundary gauges. In U(1) a corner has a singleton conjugacy class and the sphere argument fails.

## Tried on

- Yang–Mills mass gap (2026-12-26) — CHECKED failure for predetermined rotations as witnesses of the required path overlap. In the stationary full Wilson slab, use a spatial winding times the time interval. A flip of a single transverse sheet at the top and identity at the bottom have the required opposite signs. The preceding bound kills even the full affinity of any such fixed extension, including ones spread over arbitrarily many slices. ARGUED next test for a field-dependent implementation is whether the chosen face still admits the independent vertex average. The actual charged-sector criterion remains open.
