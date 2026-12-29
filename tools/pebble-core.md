---
name: Pricing shared pebbles by the first successful delivery
does: Certify a cyclic pebbling weight by combining branch capacities before and after the cheapest delivery.
use_when: Several paths compete for pairs at the same vertices and a tree weight loses that reuse.
kind: bound
field: Graph pebbling
status: proved
checked: CHECKED by Codex by deriving the clipped branch inequality and the two cases
source: https://doi.org/10.5281/zenodo.25655985 §§2–4 Table 1 and Lemmas 2–3 pp. 1–2
found: 2026-12-26
---

## Statement

PROVED. A move consumes two pebbles and sends one to a neighbour. Suppose a rooted graph contains the following distinct vertices and edges (extra edges allowed). Attach u to the root, four b_i to u, three c leaves to each b_i. For each of the six unordered pairs {i,j} add a vertex a_{ij} adjacent to a leaf of branch i and one of branch j, using each leaf once. Give u,b,c,a weights 80,40,20,14 respectively, all others zero. Every nonnegative integer configuration unable to reach the root has weight at most 564, the sum of these weights.

## Why it works

CHECKED. Normalize c→b→u moves until each c,b holds at most one. They preserve the non-a weight W and u holds at most one. Let B_i count branch i's b,c weight, h the total pairs available at a and q_i the pairs incident to i. Then Σq_i=2h and q_i≤h. It suffices to bound W+28h by 480, reserving 84 for unpaired pebbles. If j≤q_i deliveries to leaves cannot bring an additional pebble to u, then B_i+20j≤100. Indeed three leaves retain at most three singles and at most one pebble can remain on b after transfers.

If no delivery is possible, summing at j=q_i gives W+40h≤400+80C(u). Otherwise u is empty. Use the minimum k of a-moves to put a pebble on u, with 1≤k≤min(4,h). The resulting W+20k and h−k obey the previous bound, so W+40h≤480+20k, enough for 3h≥5k. Otherwise apply the initial branch tests with j=min(q_i,k−1). Their sum of j is ≥2(k−1) since min(q_i,k−1)≥q_i(k−1)/h. Thus W+28h≤440−40k+28h<440+20k/3≤480.

## Limits

The first-delivery calculation uses only directed moves along these displayed paths. A fresh zero-weight vertex may be assigned weight t≤half a neighbour's weight at cost t in the bound by moving all its pairs. The core alone need not cover the graph. Formal proof not replayed.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No application seen. An integer resource consumed at a shared vertex is essential here.
- Hurlbert's Class 0 conjecture for odd graphs, PROVED in the paper as a partial bound. In K(9,4) append 58 vertices by the half-weight rule and average over root symmetries. The minimum off-root weight is 8 and the budget 1040, giving at most 130 in a losing position. Reaching 125 by averaging would require all off-root weights to agree.
