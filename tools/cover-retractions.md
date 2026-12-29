---
name: Upgrading dense image by comparing retractions on covers
does: Retractions on a separating family of covers turn finite-quotient density into an actual isomorphism.
use_when: There is a global retraction and finite tests determine maps on the lifted subgroup uniquely.
kind: rigidity
field: Geometric group theory
status: proved
checked: Codex proved the separated-cover argument and inspected the supporting Endgame and SplittingKernel proofs
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/friedl-vidussi-twisted-alexander.html §5, EV 3.9 and its background, with the pinned Endgame.lean theorem bijective_of_leftInverse
found: 2026-12-28
---

## Statement

CHECKED (abstract version). Let $p:A\to B$ be a group map with retraction $r:B\to A$, so $rp=1_A$ as maps. Let $\mathcal N$ be a family of finite-index normal subgroups of $B$ with trivial intersection. For each $N$ put $A_N=p^{-1}N$ and $p_N=p|_{A_N}:A_N\to N$. Assume

1. $B=p(A)N$,
2. $p_N$ has a retraction $r_N:N\to A_N$,
3. maps $N\to A$ agreeing on $p(A_N)$ are equal.

Then $p$ is bijective. For (3) it suffices that $A$ be residually finite solvable and that restriction along $p_N$ be injective on homomorphisms to every finite solvable group.

## Why it works

CHECKED. Compare $r|_N$ with $r_N$ followed by inclusion in $A$. They agree after $p_N$, hence $r(N)\subseteq A_N$. For each $b=p(a)n$ one now has $p(r(b))=p(a)p(r(n))\equiv b\bmod N$. Intersect over $N$. The sufficient condition follows by separating unequal values in a finite solvable image.

PROVED. The [group argument](https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/library/Canon/Lemmas/TwistedAlexander/Detection/Endgame.lean) takes the covers from a residually finite ambient group making two edge maps conjugate. It has the stronger $B=p(A)[N,N]$. In the free case [the retraction proof](https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/library/Canon/Lemmas/TwistedAlexander/Detection/Retraction.lean) sets up Fox derivative rows for words mapping to a basis element or the identity. Extension of derivations provides solutions on finite solvable quotients.

## Limits

CITED. The ordered group argument promoting those solutions to retractions was not checked. Retractions chosen on covers need not automatically be compatible with $r$. That compatibility is exactly what (3) buys. An isomorphism on a family of completions alone is insufficient input.

## Tried on

- Yang–Mills mass gap (2026-12-28) · ARGUED. No direct use. Equality after separating finite tests is qualitative and controls no physical norm.
- Grothendieck rigidity for residually finite groups (2026-12-28) · ARGUED. For a candidate proper inclusion with indistinguishable finite images, try to establish retractions on the chosen family and uniqueness on each cover. A failed retraction is the first obstruction.
