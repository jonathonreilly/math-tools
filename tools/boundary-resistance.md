---
name: Boundary gap by resistance diameter and complementary cuts
does: Bracket the gap of a trace energy using point and cut resistances.
use_when: The interior minimizes energy at prescribed boundary values.
kind: decay-and-gaps
field: Analysis on graphs
status: proved
checked: none
source: [arXiv 2612.02731](https://arxiv.org/abs/2612.02731) (1.2), Thm 6.9 and Prop 6.12, [2026-12-03 L19–21](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-03-luna.md#L19-L21)
found: 2026-12-03
---

## Statement

Let a probability boundary carry a quadratic energy $E$ with constants null, continuous bounded form core and positive variance functions. Set $\sigma=\inf E(f)/\mathrm{Var}(f)$, $D=\sup_{x,y,f:E(f)>0}|f(x)-f(y)|^2/E(f)$ on the core (require zero-energy functions constant), $p=\sup_A\mu A(1-\mu A)$. For clopen cuts with indicator in the form domain put $r_A=1/E(1_A)$. Then $1/(pD)\le\sigma\le1/\sup_A\mu A(1-\mu A)r_A$ using nontrivial admissible cuts on the right.

## Why it works

Write the normalized range as a mixture of indicator levels. Convexity bounds variance by $p$ times squared oscillation. Test the opposite direction with the minimum-energy extension of a cut.

## Limits

Use the trace energy including harmonic extension. Infinite diameter or missing cuts can make a side vacuous.

## Tried on

- Yang–Mills mass gap (2026-12-03): Open. A Royden boundary comparison would need a uniform Wilson trace energy. No such identification was found.
- Yang-Mills mass gap (2026-12-29), row 2756, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, one trial. Translated all omission locations together and bounded both the sum of losses and the sum of their squared spatial differences. Outcome: PROVED (170). Dyadic cubes in three spatial dimensions avoid a power loss in the point estimate. The polarized bound still costs the geometric mean of the two diagonal budgets. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-chains.md).
