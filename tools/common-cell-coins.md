---
name: Extracting independent choices from interacting cell assignments
does: Trim many pair-specific minorants to common cells and reveal only the choices touched by flagged residual factors.
use_when: Pair exclusions destroy independence but their integrated cost depends only on counts in cells.
kind: construction
field: Probability and statistical mechanics
status: proved
checked: Codex checked the intersection budget, conditional disintegration and a joint missing-edge bound. The gas estimates supplying the hypotheses were not replayed.
source: https://hexagonmath.org/2612.06694v1 §8 subsection on two thinnings and cell weights
found: 2026-12-26
---

## Statement

PROVED in the gas extraction. Here is the conditional finite version. On a loopless graph of maximum degree $\Delta\ge1$ prepare $M\ge1$ choices per edge. Each independently chooses either endpoint fairly and samples a uniform point on that endpoint's common set. Suppose that after integrating positions the bit law has density proportional to $\prod_v Z_v(k_v)$ against the independent law, where $k_v$ counts assignments to $v$ and $1-\epsilon\le Z_v(k)\le1$, $0\le\epsilon<1$. One can reveal a mask and all discarded choices so the remaining edges carry exactly independent fair bits given that information. For any specified $r$ edges the probability all are discarded is at most
$$\min(1,2^r\epsilon^{\lceil r/\Delta\rceil}).$$

## Why it works

CHECKED. Split each $Z_v=(1-\epsilon)+(Z_v-1+\epsilon)$. Given all bits, flag each vertex independently with probability $(Z_v-1+\epsilon)/Z_v\le\epsilon$. Discard all edges meeting a flag. In the joint density every unflagged factor is constant. After fixing the incident bits all remaining factors are constant too. The probability bound follows by choosing a flagged endpoint for each missing edge. At least $\lceil r/\Delta\rceil$ distinct flags are necessary. The mask by itself need not be independent of the original choices.

**PROVED · How to obtain common sets.** On cells of unit area, first split each proposal using a minorant that chooses fairly between two possibly proposal-specific uniform sets of area $1-\nu$. Keep at most $M$ successful labels per edge **before** intersecting sets. In each cell the remaining intersection has area at least $1-\Delta M\nu$. Choose a common subset of area $1-\tau$ with $\Delta M\nu\le\tau<1$. The second mixture weight in the base law is $(1-\tau)/(1-\nu)$, independent of endpoint. If the exclusion tilt lies in $[0,1]$ and the one-proposal integral after fixing others is at least $1-\tau$, conditional second failure is at most $\tau/(1-\tau)$. Discard an edge on any failure. With the bound valid under each partial exposure, $r$ specified edges all failing this stage costs at most $(M\tau/(1-\tau))^r$. Reveal unused positions. Exclusions confined to each cell and symmetric in the new points then integrate to functions of the counts alone. The lower bound on these functions still has to be proved.

## Limits

Intersecting all initially proposed sets can exhaust a cell. The two mixture weights are base weights and cannot simply be taken as independent probabilities after exclusions. Keeping the point positions or labels identifying their origins may reveal the supposedly fresh choices. The gas proof also needs estimates for the first supply of proposals and for restoration of names.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED, failed with a direct plaquette split. A Wilson factor ranges from $e^{-2\beta}$ to one. The constant minorant tends to zero, leaving no useful uniform flag bound. ARGUED, test after integration of a block only if a positive near-constant factor is uniform over the retained alternatives. Compare two alternatives with different boundary holonomies first.
- BKT transition in the continuum gas (2026-12-26) — PROVED use in §8 to supply the bits for [sector-twist](sector-twist.md), conditional here on the cell estimates. The headline transition has not been independently verified.
