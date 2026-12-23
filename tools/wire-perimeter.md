---
name: Half-perimeter lower bound for approximate wire synthesis
does: Bound the local wire resources needed to synthesize shared indices with two errors.
use_when: A sum of tensor networks must reproduce one multiparty label.
kind: bound
field: Tensor geometry
status: proved
checked: 2511 T3 checked the binary counterexample only
source: [M5:76–97](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L76-L97) and [M5:285–334](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L285-L334), [Methods L168–174](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L168-L174), [check C137–138](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63-check.md#L137-L138)
found: 2026-12-19
---

## Statement

Place factors in the plane. A shared label of size $d$ denotes $\sum_{i=1}^d e_i^{\otimes k}$ at its $k$ sites, costing half the convex hull perimeter times $\log_2 d$ (two sites cost distance times $\log_2 d$). Add costs on tensor products. Let $Y$ be such a product of cost $w$. Suppose $Y^{\otimes n}$ differs from a dyadic tensor by a sum of a relative Euclidean $o(1)$ error and an entrywise integer multiple of $2^q$, $q\ge1$. If the dyadic denominator has exponent $o(q)$ and the tensor is a sum of $\exp(o(n))$ images of two-site wire products by site-local linear maps, some product costs at least $nw-o(n)$.

## Why it works

Contract many tiles so external labels scale with boundary. The tensor functional charges direct sums logarithmically and sees the whole hull. A unit equilateral triangle costs $1.5$ per shared bit.

## Limits

The two error models are specific. Cut ranks alone miss the third site.

## Tried on

- Yang–Mills mass gap (2026-12-19): Failed as a direct entropy bound. The symmetric binary pair with correlation $s>0$ has rank two even as its four-root affinity $1-s^2/2$ tends to one. No Wilson divisibility budget is known.
