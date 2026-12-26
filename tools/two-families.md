---
name: Two ordered families for entropy cancellation
does: Bound cut entropy or conditional information using ordinary mutual information only against earlier sets of the same family.
use_when: A partition cannot separate all touching pieces, but two different traversal orders are possible.
kind: local-to-global
field: Quantum information
status: proved
checked: Codex checked both chain rules and the complementary conditioning set. The planar tilings were not audited.
source: OpenAI math, [§11, two families](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-two-dimensional-area-law-from-a-global-spectral-gap-September-24-2026/build/sections/10-geometry.tex#L20-L67), [§3, cell conditioning](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Polynomial-PEPS-approximation-of-gapped-square-grid-ground-states-September-24-2026/build/sections/02-information.tex#L148-L218)
found: 2026-12-22
---

## Statement

**PROVED.** In a pure state of finitely many finite-dimensional registers write $A=D\sqcup A_0\sqcup A_1$ with each $A_f$ an ordered disjoint union of tiles $U$. Let $P_U$ be the union of earlier tiles in the same family. Use von Neumann entropy $S$ and mutual information $I(U:V)=S(U)+S(V)-S(UV)$.
1. If $I(U:A^cP_U)\le\delta_U$ for each tile then $S(A)\le S(D)+\tfrac12\sum_U\delta_U$.
2. Partition $A^c=B\sqcup C\sqcup E$. If $I(U:CBP_U)\le\delta_U$ for family zero, and $I(U:CEP_U)\le\delta_U$ for family one, then
$$
 I(A:C\mid B)\le 2\log\dim\mathcal H_D+\sum_U\delta_U,
$$
where $I(A:C\mid B)=S(AB)+S(BC)-S(B)-S(ABC)$.

## Why it works

**CHECKED.** For (1), expanding $S(A^c A_f)$ from $A^c$ gives a lower bound $S(A)+\sum_{U\subset A_f}(S(U)-\delta_U)$. Its complementary entropy is at most $S(D)+\sum_{U\subset A_{1-f}}S(U)$. Add both inequalities.

For (2) read family zero forward, then $D$, then family one backward. The chain term $I(U:C\mid Z)$ costs at most $I(U:CZ)$. For family one first replace $Z$ by $(UCZ)^c=E P_U$ using purity. Bound the middle term by twice its log dimension.

## Limits

**CHECKED.** Earlier tiles must be tested jointly with the designated exterior. Pairwise bounds fail even for parity correlations. For a mixed state a purifier must be included in the relevant exterior. No geometric decomposition or decay is automatic.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** Try a purified pair of opposite slabs with two ordered coarse partitions. Check information with the purifier included, then test whether the result controls a full return probability. Small ordinary information can miss a rare large likelihood ratio.
- **ARGUED · Higher-dimensional area law (2026-12-22), open.** Seek two families with total exceptional volume of boundary order. A construction needing three families loses the exact cancellation.
