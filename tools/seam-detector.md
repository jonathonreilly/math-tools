---
name: Neutral detectors from compatible piece representations
does: Produce a functional on glued states without a global representation.
use_when: Oppositely oriented pieces agree on a boundary algebra but retain different interior holonomies.
kind: construction
field: Four-manifold topology
status: conditional
checked: none
source: [M8:39–52](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exotic-four-spheres-detected-by-Khovanov-homology-December-4-2026/build/main.tex#L39-L52) and [M1:38–50](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-smoothly-knotted-two-sphere-with-infinite-cyclic-knot-group-December-4-2026/build/main.tex#L38-L50), [Methods L282–288](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L282-L288) (X-head 242–287, K-introduction 191–234)
found: 2026-12-19
---

## Statement

Let $U$ be a right and $V$ a left module over $A$ over a field. A bilinear detector $B$ descends to $U\otimes_A V$ exactly if $B(ua,v)=B(u,av)$ for every $a$. If charges must lie in two transverse lines with trivial intersection, only charge zero contributes. A nonzero evaluation there survives further quotienting provided every additional relation lies in the detector kernel.

## Why it works

Use opposite orientations to cancel scalar choices and match the full endomorphism algebra. Squared traces may vary on independent lifts while matching on the seam.

## Limits

Matching only a generating vector need not handle mediating surfaces. The source also needs a cofiber degree exclusion to protect ordinary classes.

## Tried on

- Yang–Mills mass gap (2026-12-19): Failed for odd-charge deletion alone. Neutral observables retain squared traces and require their own estimates.
