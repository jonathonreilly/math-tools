---
name: Orbit separation on a measured quotient
does: Exclude a surviving high-weight line without requiring the quotient to inherit every original structure.
use_when: Equation translates separate only part of a filtered space.
kind: rigidity
field: Period theory
status: proved
checked: none
source: [M11:261–340](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Monodromy-and-algebraic-relations-among-periods-December-11-2026/build/main.tex#L261-L340) and [M4:219–305](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Algebraic-independence-of-odd-zeta-values-December-11-2026/build/main.tex#L219-L305), [Methods L248–254](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L248-L254)
found: 2026-12-19
---

## Statement

Let $V$ be finite dimensional, $K$ the common kernel of all translates of a row, $Q=V/K$ of dimension $d>0$. Suppose a candidate outside $K$ forces its image into filtration level at least $m$ in a family of descending weighted flags on $Q$ for arbitrarily large $m$. If all weights are bounded below by $-B$ and the mean weight is at most $C$ uniformly, this is impossible.

## Why it works

Push the measured state down before simplifying background flags. An adapted basis has mean at least $(m-(d-1)B)/d$. Test monomials in one direct sum with one group element throughout.

## Limits

The uniform estimates must survive passage to the quotient. Arithmetic orbit density is another input. Finite word truncation works one polynomial at a time.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. Test all separating functionals before future contractions. A scalar vacuum evaluation can vanish on a nonzero tensor and $z$ survives multiplication by $z^{-1}$.
