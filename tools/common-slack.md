---
name: Simultaneous local comparison of increments
does: Control a new record after prior observations by taking both losses at the same local sample.
use_when: A local price is random and the test is chosen after fixing the comparison law.
kind: comparison
field: Arithmetic geometry
status: proved
checked: 2511 T4 checked the XOR obstruction
source: [M3:121–269](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026/build/main.tex#L121-L269) and [M15:187–266](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L187-L266), [Methods L176–182](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L176-L182)
found: 2026-12-19
---

## Statement

Let $H$ be a geometric cost, $P_{p,\lambda}$ local costs jointly defined on one probability space per prime for all records and scales. Assume $D_p(T)=H(T)-P_{p,\lambda}(T)\ge0$ and $\sum_p ED_p(T)\le\lambda h(T)$ for every record. For any two records the sum of expected absolute errors in the $T\to T'$ cost increment is at most $\lambda(h(T)+h(T'))$. Concretely for nonzero integral matrices $T,T'$ of any shapes, let $d_1,\ldots,d_q$ be a matrix's nonzero Smith factors, $H=\log q$, $P_{p,\lambda}=\log\sum_{j=1}^q p^{-\lambda v_p(d_j)}$ and $h=\log\|T\|_F$. The bound holds for every common $\lambda>0$ without further hypotheses.

## Why it works

In the matrix case AM–GM bounds $D_p$ by $\lambda(\log p)\sum_j v_p(d_j)/q$. The product of the Smith factors divides a nonzero maximal minor of absolute value at most $\|T\|_F^q$. Sum over primes, then take the difference of the two losses. For general tensors the source takes limits of laws at unit scale before dilating, retaining joint evaluation at each place.

## Limits

For $\mathrm{diag}(1,p^m)$ the gcd misses $\log[2/(1+p^{-m\lambda})]$. A pointwise favorable comparison need not compose. Hodge flags need a separate transport construction.

## Tried on

- Yang–Mills mass gap (2026-12-19): Failed for marginal prices. Independent fair bits each reveal nothing about their XOR, but the second given the first reveals $\log 2$. Keep the cylinder order fixed.
