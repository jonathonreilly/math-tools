---
name: Detecting vanishing by an embedded bridge
does: Test mod-two web instanton vanishing by a single transverse sphere and propagate nonvanishing through vertex excision.
use_when: A trivalent spatial graph has local singular holonomy and a nonvanishing test depends on where one puts an auxiliary marking.
kind: local-to-global
field: Instanton homology of webs
status: proved
checked: CHECKED by Codex. Verified the punctured-sphere obstruction and the order of choices in vertex removal.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/instanton-webs-tait-colourings.html — §§3, 5–7, HK 4.1–5, 4.9–10 and 4.15
found: 2026-12-28
---

## Statement

PROVED in outline with CITED excision and nonvanishing inputs (HK 4.1). For a spatial web $K\subset\mathbb R^3$ in the paper's smooth category (compact, smooth edges, finitely many trivalent vertices with local tripod models, circles allowed), take Kronheimer–Mrowka $J^\sharp$ over $\mathbb F_2$ with Hopf-link marking at infinity. For every admissible choice of auxiliary data this finite-dimensional space is zero iff a smooth embedded sphere misses all vertices and meets the web in exactly one point, transversely in an edge.

The reusable move for the converse is HK 4.9. Work in a closed connected oriented smooth 3-manifold. Call a web visible when every auxiliary Hopf ball off the web and every compatible singular orbifold structure admit a suitable marked bundle with nonzero mod-two homology. Fix two distinct vertices. For **every** pair of disjoint oriented tripod charts at them, suppose **some** matching of their tripods by a linear isometry and radial inversion gives an oriented glued manifold with visible web. Then the original web is visible.

## Why it works

CHECKED. A sphere punctured once is simply connected, so a flat complement connection has trivial holonomy on its small peripheral loop. The required nonidentity meridian rules this out. The implication from no flat bundle to acyclicity uses a CITED equivariant contraction. In reverse, fix the ball first, then shrink both vertex charts away from it. The universal chart hypothesis still applies. CITED. Excision across three-pointed spheres transports the witness back with a theta factor of rank one. Split disjoint spheres first, then pair vertices, choosing the last matching for an even tight link. The base cases include taut sutured instanton nonvanishing.

## Limits

I did not verify compactifications, excision or the induction producing the last matching. A graph bridge alone is insufficient evidence for the required sphere. Visibility is stronger than a witness at one convenient marking. No equality with the number of Tait colourings follows.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. No direct use seen. Excluding a flat sector by forced holonomy gives no suppression rate for the untwisted Wilson sum.
- Planar web dimension conjecture (2026-12-28) · ARGUED. For a bridge, summing the three different nonzero Klein-four labels at every vertex on one side forces the cut label to be zero. Thus both counts vanish there. For a bridgeless web, nonvanishing alone cannot determine the dimension.
