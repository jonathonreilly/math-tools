---
name: Contact amplification by a missing jet dimension
does: Force inclusion when a missing germ would impose too few low-order conditions.
use_when: Degree growth beats jet rank by one dimension.
kind: rigidity
field: Transcendence theory
status: proved
checked: none
source: [M14:479–556](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Schanuels-conjecture-December-11-2026/build/main.tex#L479-L556) and [M7:367–486](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/build/main.tex#L367-L486), [Methods L256–262](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L256-L262)
found: 2026-12-19
---

## Statement

Suppose degree-$d$ spaces have dimension at least $c d^h$ with $h\ge1$ and mean adapted vanishing order at most $Cd$. If exclusion of a germ would give rank at most $C_L j^{h-1}$ for restriction to jets below $j=\lceil Ld\rceil$ for all large $d$ and each fixed $L$, exclusion is impossible.

## Why it works

The jet kernel forces mean order at least $j(1-C_L j^{h-1}/(cd^h))$. Choose $L>C$ first, then $d$, then any branch for which both bounds hold.

## Limits

One must control constants through the final branch choice. In the family variant each missed component must consume a new defect unit, so $t+1$ misses exceed a parameter budget $t$.

## Tried on

- Yang–Mills mass gap (2026-12-19): Failed for parameter counting alone. One scalar parameter at $d$ distinct values is separated by $d$ monomials. Uniform degree and conditioning are missing.
