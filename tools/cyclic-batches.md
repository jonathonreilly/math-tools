---
name: Cyclic batching of pair and triple operations
does: Four translation templates cover a structured product list once with at most 144 products per batch.
use_when: Weights depend on object type and shared operands move under cyclic shifts.
kind: construction
field: Arithmetic circuit scheduling
status: proved
checked: Cyclic gap classes, pair distances and storage count by Codex (hand check)
source: https://hexagonmath.org/2612.05811v2 §8, pp. 11–13
found: 2026-12-22
---

## Statement

PROVED finite schedule. On $\mathbb Z/10$ take a 16-product job per unordered triple, a 16-product closing job per pair, a 24-product path job per pair. Denote a set by its digits. For each row translate all entries together by $0,\ldots,m-1$ modulo ten. The following disjoint batches cover these jobs.

| $m$ | Triples | Closing pairs | Path pairs | Products per translate |
|---|---|---|---|---|
| 10 | all in 01236 except 012 | none | none | 144 |
| 10 | 017 | all in 017 | all in 017 | 136 |
| 5 | 027,257,024,579 | 02,57,27 | 27 | 136 |
| 2 | none | none | 02,24,46,68,08 | 120 |

## Why it works

CHECKED. Cyclically ordered triple gaps modulo rotation classify translation orbits, each of size ten. The first row's nine types are 127,154,217,244,334,118,145,235,136. The second adds 163 and the third adds 253 and 226 with their translates by five. For pairs the second row covers distances 1,3,4. The third covers distance five and the closing jobs of distance two. The last row takes the two parity classes of paths at distance two. Thus there are 27 batches. Two further batches of 130 and 140 handle the paper's distinct boundary and center jobs.

## Limits

PROVED scheduling arithmetic. For 400 blocks per matrix, cache 127 expensive cut values per input in spare output slots while recomputing 360 cheap ones per input as needed. $144+254\le400$. With 487 separate accumulators and two 144-block workspaces the total is 1975 blocks. The decomposition itself is CITED. The speedup is tested only by the paper. I did not run benchmarks.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct analytic use seen. The scheduling lemma may reduce memory for orbit sums, but cannot improve their signs or asymptotics.
