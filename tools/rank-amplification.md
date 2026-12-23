---
name: Wrong-label suppression by disjoint rank products
does: Isolate one large-rank sector among exponentially many labels.
use_when: A wrong guess forces a rank loss in the next differential of a complex.
kind: algebraic
field: Algebraic geometry
status: proved
checked: 2510 derives the rank versus norm counterexamples
source: [M19:440–533](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Tate-conjecture-for-divisors-in-positive-characteristic-December-19-2026/build/main.tex#L440-L533) and [M19:662–682](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Tate-conjecture-for-divisors-in-positive-characteristic-December-19-2026/build/main.tex#L662-L682), [Methods L77–84](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L77-L84)
found: 2026-12-19
---

## Statement

For at most $\ell^t$ wrong labels, take $r$ separate tensor factors per label. If every wrong factor has rank fraction at most $1-\delta$ and each correct factor at least $1-t^{-10}$, in the same ambient product dimensions, the sum of wrong ranks costs at most $\ell^t(1-\delta)^r$ of that dimension. Subtracting their maps leaves fraction at least $1-rt^{-10}-\ell^t(1-\delta)^r$ of rank when applied as a perturbation of the correct product.

## Why it works

A larger preceding image forces a smaller next rank because the composite vanishes. The source rules out a twisted line for a wrong guess. Multiply ranks on disjoint factors and charge the resulting total defect once.

## Limits

Fixed $\delta>0$ and $r$ of order $t^2$ suffice for fixed $\ell$. A rank-one projection can carry all state weight while $\epsilon I$ has full rank.

## Tried on

- Yang–Mills mass gap (2026-12-19): Failed as a direct thermal argument. Independent repetition multiplies log affinity and cost equally. A weighted lower bound and a cheap implementation of exchange are missing.
