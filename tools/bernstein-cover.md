---
name: Closed Bernstein cover with alternative witnesses
does: Prove a continuum inequality from an exact finite tree with a different lower witness on each leaf.
use_when: One global polynomial bound fails but several local estimates overlap.
kind: computation-to-proof
field: Certified inequalities
status: proved
checked: Dec 18 scan checked the split example, no kernel replay
source: 2612.29420v1 [Ting-Chun Huang, Theorem 1.1(a), sections 8.6 and 15](https://arxiv.org/html/2612.29420v1) [2026-12-18 L441–451](../reports/arxiv-scan-2026-12-18-astra63.md#L441-L451) and 2612.27837v1 [Chaitanya Chhabra and Srinjoy Som, sections 1 and 7](https://arxiv.org/html/2612.27837v1)
found: 2026-12-18
---

## Statement

Cover a compact box recursively by closed child rectangles with verified union. On each leaf prove a lower polynomial bound for the target, rescale to a unit cube and express it in products of $x^i(1-x)^{d-i}$. Nonnegative certified lower coefficients on every leaf suffice. For nonnegative integer polynomial products a radix greater than the product of coefficient sums prevents carries.

## Why it works

Each basis product is nonnegative. Split $(2x-1)^2$ at one half to obtain $(1-u)^2$ and $u^2$ despite the negative original middle coefficient. Separate positive and negative packed products.

## Limits

Neither half proves strict positivity. Check the common face. The knot control separates proof of the certificate implication from compiled evaluation of 1,358 Boolean terms.

## Tried on

- Yang–Mills mass gap (2026-12-18): Open. First reduce Wilson data to a compact family with a rigorous tail. Include all rounding and reduction steps in the kernel proof.
