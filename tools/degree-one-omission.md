---
name: Degree-one omission and rational transport
does: Polynomial projection degrees on symmetric product leaves force rational recovery of a coordinate and a family of birational symmetries.
use_when: A collection of multivalued correspondences has compatible projections and uniformly bounded leaf dimension.
kind: rigidity
field: Birational geometry
status: proved
checked: CHECKED by Codex for degree growth, the three-slot cocycle and ordered inverse flows
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-effective-log-Iitaka-fibrations-for-fourfolds-September-26-2026/build/sections/transports.tex#L13-L365 (many-factor contradiction) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-Pluricanonical-Iitaka-Fibrations-October-3-2026/build/sections/diagonal.tex#L517-L786 (arbitrary dimension)
found: 2026-12-26
---

## Statement

**PROVED.** There is no sequence of finite surjections \(\pi:Y\to V\) between normal projective complex \(n\)-folds of fixed \(n\ge1\), generically cyclic torsors of orders \(r\to\infty\), with countable \(\mathrm{Bir}(V)\), ample rational Cartier \(L\) on \(V\) and common \(c,C>0\) such that at very general points
\[
 \varepsilon(L)\ge c,\quad \varepsilon(\pi^*L)\ge cr^{1/n},
 \quad \varepsilon(P_t)\le Ct^2 .
\]
Here \(\varepsilon\) is the infimum of degree divided by multiplicity over curves through the point. \(P_t\) pulls back the sum of the \(t\) copies of \(L\) to \(Y^t/G_{\rm diag}\). The last inequality need only hold eventually for each fixed \(t\ge2\).

## Why it works

**PROVED.** Fix a large \(T\) first. Close covering curves of marked cost at most \(B=CT^2+1\) under permutations, deck translations and nonconstant projections through size \(T\). Projection cannot increase cost since image multiplicity times mapping degree dominates source multiplicity. The chain-order lemma bounds each generic leaf degree by \((h_t B)^{h_t}\), \(h_t\) its dimension. A fibre of dimension \(a>0\) over one slot would give degree at least \(c^{h_t}r^{a/n}\), by fixing a lift of that slot and using the other copies upstairs. Hence every projection to a slot is generically finite for large \(r\).

The image leaves in \(V^t\) have nonincreasing dimensions in \([1,n]\) and first-slot degrees \(d_t\le K T^{2n}\) for \(K=\max_{1\le h\le n}(h(C+1)/c)^h\). At equal dimensions the omission map is dominant on the lower leaf and has integral degree \(d_t/d_{t-1}\). Take \((T-1)/n-1>\log_2(KT^{2n})\). On a constant stretch some omission has degree one, hence by symmetry all omissions at that size \(k\ge3\) do.

The leaf tangent plane maps injectively into each slot. Its slot image depends only on that slot, and the isomorphism \(R(x,y)\) between two images depends only on those two, by intersecting the coordinate fields after omissions. Lifting through three slots gives \(R(y,z)R(x,y)=R(x,z)\). Transport a vector from a reference point to get a nonzero rational vector field with simultaneous local flow preserving the quotient \(\xi_k\). Birational omission gives rational last-coordinate evaluation from the other slots and the leaf name. With fixed reference tuple \(u\), the flow on \(y\) equals \(\mathrm{ev}(E_z(u),\xi_k(u,y))\). Thus each small time gives a rational map with rational inverse. Moving one general point contradicts countability.

## Limits

**CHECKED.** If all ratios on a stretch of length \(l\) exceed one, then \(d_{\rm last}\ge2^{l-1}\) even if the first degree is unknown. Equal rank alone would leave a correspondence. One nonzero field suffices, or reverse the order when inverting composed flows. I did not independently construct the quotient or recheck all generic-field extensions.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** Replica test failed at the first requirement. Dimensions of positive-energy transfer spaces have no supplied integer divisibility law under forgetting a replica. Continuous small singular values can coexist with constant rank.
- **PROVED · Canonical index (2026-12-26).** Rules out the final high-index sequence once separate scalar and diagonal estimates hold. No uniformity in all product sizes at once is needed.
