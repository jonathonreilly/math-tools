---
name: One witness outside every standard exception
does: Replace a family of failed bounded searches by one simultaneous witness in an elementary extension.
use_when: Finite exception lists can be united and thresholds increased together.
kind: logic
field: Diophantine geometry
status: proved
checked: 2511 B7 checked nonattainment
source: [M26:546–607](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L546-L607) and [M26:637–700](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L637-L700), [Methods L202–208](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L202-L208), [check C117–119](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63-check.md#L117-L119)
found: 2026-12-19
---

## Statement

Let $H\ge0$ be a definable real height and $R$ a definable real excess bounded above on bounded-height sets. Fix $\epsilon>0$ and a collection of definable exceptions closed under finite unions. If no standard pair $(E,B)$ gives $R(x)\le\epsilon H(x)+B$ off $E$, then some elementary extension has one point outside all standard exceptions with $H$ larger than every standard integer and $R/H\ge\epsilon$. Thus a proof of $R=o(H)$ at every such single point suffices. This version assumes failure of the bounds in the structure. For failure of a proof search, use models of the search theory and its finite consistency instead.

## Why it works

Add a named witness to the elementary diagram. Union and maximum make every finite part satisfiable. Bounded-height control makes the witness large. At that scale build auxiliary points by congruences. Charge a prime meeting several factors with positive orders $v_i$ only once, retaining $\sum v_i-1$ even for simple contacts. In the manuscript, derivative rows correct Hermite translations when the auxiliary coordinates agree to lower precision than the matrices. Only the original point needs excess.

## Limits

This does not produce an ordinary optimizing law. On the compactified half-line $[0,\infty]$, constant paths with law $(1-1/n)\delta_n+\delta_0/n$, together with $\delta_\infty$, form a compact family with endpoint-mass infimum zero attained nowhere.

## Tried on

- Yang–Mills mass gap (2026-12-19): Failed for a minimizing stationary pressure law. A repair would have to construct helpers from the same finite observation law.
