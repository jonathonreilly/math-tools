---
name: Transport of edge marginal extension costs
does: Converts a weighted comparison of entropy extension costs into a partition-function inequality.
use_when: Energy terms depend only on edges and the same local data can be extended on another graph.
kind: comparison
field: Graph inequalities and information theory
status: proved
checked: Codex checked the Gibbs variational cancellation and the doubled-cycle obstruction by hand. No proof replay.
source: https://hexagonmath.org/2612.08224v1 Theorems 2 and 5, finite version
found: 2026-12-26
---

## Statement

**PROVED.** Let $F,G$ be finite simple graphs with edges and no isolated vertices. Use finite alphabets with positive product references $\mu$ on $G$. For a compatible edge table $\beta$, set $I_G(\beta)=\min_{P:P_e=\beta_e}D(P\Vert\mu)$. A homomorphism $\phi:F\to G$ pulls back alphabets, references and edge laws to separate copies at each vertex of $F$. Suppose a probability $w$ on such maps has expected vertex and edge preimage counts at most $c>0$ and $\sum w_\phi I_F(\phi^*\beta)\le c I_G(\beta)$ for every choice of these data. For each map in the support give positive vertex and edge factors on $F$. At each vertex and edge of $G$ take the product of corresponding factors over preimages and maps, each raised to $w_\phi/c$, matching the order of endpoints. Empty products are one. With $Z$ the reference expectation of the product of all factors,
$$
 \prod_\phi Z_{F,\phi}^{w_\phi}\ge Z_G^c .
$$

## Why it works

**CHECKED.** Use the target Gibbs law for $\beta$ and its least-entropy-cost extensions for source trials. Expected log factors then cancel. The difference of log partition functions is the unused entropy allowance plus the mean divergence from the source Gibbs laws.

## Limits

**CHECKED.** Consistency on single vertices need not give a joint extension. On $C_{2n}\to C_n$ the table of equal uniform letters on $m$ symbols costs $(2n-1)\log m$ instead of $2(n-1)\log m$. The required cost two fails.

## Tried on

- Yang–Mills mass gap (2026-12-26). **ARGUED · open for the actual edge data.** Bridge four successive half-intervals using a joint law $Q$ with every circular pair marginal equal to the short cycle's opposite-slice law $J$. Then $p_n\le D(Q\Vert J_{12}\otimes J_{34})$. A deterministic common label costs $\log m$ and kills smallness.
