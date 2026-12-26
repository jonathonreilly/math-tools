---
name: Gluing unrestricted attachments by two-valued labels
does: Compare a pushout of nerves with the nerve of an actual categorical pushout despite identifications on the old side.
use_when: Local contractions disagree on overlaps but the old part is downward closed and retracts from its upward closure.
kind: local-to-global
field: Higher category theory
status: proved
checked: Codex checked the fiber adjunction, the intersection labels and the finite induction.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Thomason-Model-Structures-in-Every-Strict-Higher-Dimension-September-25-2026/paper.pdf §§4–6, labelled attachments, couniversality and attachment comparison
found: 2026-12-26
---

## Statement

PROVED. Let $1\le n\le\infty$, let S be the Street nerve of strict globular n-categories and $U=c_n N$ the ordinary poset nerve followed by the left adjoint of S. Let $A\subset B$ be a full down-set of a small poset. On $Z=\uparrow A$ suppose each z has a greatest old element $r(z)\le z$. For any strict map $U(A)\to X$, write $Y_D=X\amalg_{U(A)}U(D)$ when $A\subset D\subset B$. Then $S X\to S Y_Z$ and the natural comparison
$$
 S X\amalg_{S U(A)}S U(B)\longrightarrow S Y_B
$$
are weak homotopy equivalences. The attaching map need not be injective.

## Why it works

CHECKED. A map to the arrow $0\to1$ labels a full sieve by 0. Taking that fiber in the slice preserves colimits because its right adjoint adds a terminal object over 1 with empty reverse homs. Use a new initial object for the other fiber. The maximum of two labels intersects zero fibers, the minimum intersects one fibers. PROVED. For U the corresponding full fibers are U of the labeled pieces, using initial or final segments of each oriental. Thus the fiber formula computes the actual intersections after attachment. Every Street simplex lies in a member of a cover by full sieves because its last vertex does and each vertex maps to the last. For cosieves use the first vertex.

On finite Z with a greatest new point use the [stationary prism](stationary-prism.md). Otherwise, if any new points remain, delete two different maximal new points separately. Both smaller sieves and their intersection retain r. Label X by 0. Their attached nerves form a pushout along inclusions, so gluing the three weak equivalences from X works independently of any choices of contractions. For infinite Z use finite full subposets $F\cup r(F)$ with their own old parts and the same X. Finally cover B by up-sets Z and $B\setminus A$. The latter and its intersection with Z attach unchanged. Gluing gives the comparison.

## Limits

CITED. The argument uses homotopy gluing along simplicial monomorphisms and preservation of filtered colimits here. I did not rebuild the oriental segment argument or the subsequent small-object transfer. A mixed cover by a down-set and an up-set can miss the edge $0\to1$ even when the vertices are covered.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) · No direct use. A plaquette interaction crosses pieces whose vertices cover a box. There is no terminal-vertex containment argument for its weight.
