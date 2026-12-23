---
name: Invertible sweep modulo lower width
does: Eliminate an entire filtration level by comparing an invertible leading action with a nilpotent one.
use_when: Smoothing errors factor through simpler configurations.
kind: algebraic
field: Low-dimensional topology
status: proved
checked: none
source: [M10:39–55](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Gluing-sweep-operators-and-skein-width-in-dimension-four-December-4-2026/build/main.tex#L39-L55) and [Methods L282–288](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L282-L288) (F-sweep 824–869, 984–998)
found: 2026-12-19
---

## Statement

Let $F_0\subset\cdots\subset F_m$ be a finite invariant filtration. On every positive quotient suppose an induced sweep $A$ has a left inverse and is locally nilpotent. Then $F_m=F_0$. It suffices for each vector to have the same iterated action there as a locally nilpotent piece action.

## Why it works

A left inverse of $A^k$ recovers a vector from an iterate that vanishes. In the source inverse sweeps agree to leading pole modulo lower width, and shortening a finite bar cycle reconciles the actions.

## Limits

Equality of first actions on a single class does not guarantee agreement of all iterates. Infinite descent needs a termination argument.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. Check insertion descends to the live-edge quotient. Center averaging kills odd characters while the nonconstant squared trace remains.
