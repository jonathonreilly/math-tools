---
name: Lee–Yang displacement in double covers
does: Bound the first imaginary-field zero uniformly down a tower of double covers.
use_when: The edges can change sheets without changing their positive couplings.
kind: comparison
field: Statistical mechanics
status: proved
checked: none
source: [arXiv 2612.02542](https://arxiv.org/abs/2612.02542) Thm A and §4, [2026-12-03 L15–20](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-03-luna.md#L15-L20)
found: 2026-12-03
---

## Statement

Let $G$ be finite connected, with no loops, parallel edges allowed, and $J_e>0$. Write $t_G$ for the first positive zero in $t$ of $\sum_{\sigma\in\{\pm1\}^V}\exp(\sum_{uv}J_{uv}\sigma_u\sigma_v+it\sum_v\sigma_v)$. For a nonempty tower of connected double covers with pulled-back couplings and top $H$, $t_H\le t_G-\delta$ where $\delta>0$ is the minimum first-step drop over connected double covers of $G$.

## Why it works

Expand the difference between the squared base partition function and the lifted one in induced subcovers with nonnegative coefficients. Positivity up to the first zero and a nontrivial sheet switch force strict loss. Only the first step needs a quantitative minimum.

## Limits

A disconnected trivial lift has equality. Arbitrary sheet numbers fall outside this statement. Real-field ordering alone cannot order the zeros.

## Tried on

- Yang–Mills mass gap (2026-12-03): Open. Test for a Wilson covering identity first. The comparison gives no uniform lower zero-free radius.
