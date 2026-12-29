---
name: Distinct rank differences with an aggregate penalty budget
does: Allocate a permutation and extra markers so penalized arc differences and marked sums occupy disjoint ranges.
use_when: A matching reduction leaves directed paths of length at most two and a few large rank losses.
kind: construction
field: Graph labelling
status: proved
checked: Codex checked the skipped ranks and both marker bounds by hand.
source: https://hexagonmath.org/2612.07538v1 §2.3, Lemma 3, p. 3
found: 2026-12-27
---

## Statement

**PROVED** Let g,u be positive integers, B=2(g+1)u. A digraph on B vertices consists of isolated vertices and directed paths of one or two edges with u arcs A in total. Mark u distinct sources or isolated vertices W. Nonnegative integer penalties satisfy Σ_A d≤gu, Σ_{A∪W}d≤2gu. There is a rank permutation z of 1,…,B and distinct markers r_y in 1,…,B for y∈W such that g−d_x+z(v)−z(w) on arcs x=vw are distinct in [g+1,B−u], and B+g−d_y−z(y)+r_y on W give exactly [B−u+1,B].

## Why it works

**CHECKED** For b two-edge paths there are p=u−b sinks. Rank them 1 through p. Let M,T be the largest penalties on arcs from middle vertices and from sources respectively, zero on empty sets. Write J=M+T≤gu, e=max(0,g−1−J). Assign middle ranks p+M+1 through u+M by decreasing target rank plus penalty. Assign source ranks from u+J+e+1 through 2u+J+e in the same priority order, skipping repeats of middle increments. Candidate differences strictly increase, so at most b skips suffice. Increments are positive and ≤ 2u+gu−1, enough since (g−1)(u−1)≥0.

Give marked isolates the next ranks after the entire reserved interval by decreasing penalty. Put Z_y=z(y)−g+d_y. Then u≤Z_y≤B. For sources use J+d_y≤2gu and e≤g−1. For isolate i use Q=2gu−J≥u, d_y≤Q/i and i+Q/i≤Q+1. Order by increasing Z and put r_{y_i}=Z_{y_i}−u+i. Fill unused ranks arbitrarily.

## Limits

**PROVED** To get short paths the paper groups internal vertices along two matching colours in twos and threes. An integral flow covers all but at most one per group, preventing three consecutive misses. **ARGUED** Longer paths and penalties beyond the sum bounds require new slack. I did not verify every degree case of the labelling theorem.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no use identified. The construction separates integer sums with freedom to choose the labels.
- Hartsfield–Ringel antimagic conjecture (2026-12-27) — ARGUED, try nearly biregular graphs. Check first whether missing edges can be confined to disjoint paths this short.
