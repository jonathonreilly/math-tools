---
name: Batching reachability with delayed chain bits
does: Evaluate dependent Boolean products early with at most one batch of corrected vertices per chain.
use_when: Many matrix applications read reachability in a DAG along directed chains.
kind: computation-to-proof
field: Algorithms on strings
status: proved
checked: Assistant checked the scheduling contradiction and counted corrections by the first true index
source: https://arxiv.org/pdf/2612.36971 v2 §7.3 and Lemmas 14–15 pp. 20–22
found: 2026-12-29
---

## Statement

PROVED (scheduling step). Scan a finite DAG in topological block order, starting from given reachable vertices. In one product class, represent selected edges by Boolean OR products with one source block per product and destinations strictly later. All other edges propagate exactly at their sources. Assign distinct participating sources to directed chains (paths may use intermediate vertices). Number each chain's participating vertices \(y_1,\ldots,y_m\) once in path order with strictly increasing source blocks. A vertex can supply multiple products. Sort products by source block, split consecutively into batches of at most \(B\ge1\), and evaluate just before each batch's first block. Use the bit of \(y_{i-B}\) for \(y_i\), with nonpositive indices zero. When \(y_i\) is finalized true but its substitute was false, send true along all its selected edges once. This computes exact reachability with at most \(B\) such repairs per chain. The same bound holds over successive rank groups if the numbering persists, ranks are nondecreasing on chains and earlier ranks are finalized before later groups.

## Why it works

CHECKED. A batch using \(i>B\) starting no later than block \(i-B\) on that chain would include products from at least \(B+1\) distinct blocks. Thus the substitute is available. A true substitute certifies the later bit by the chain path. Misses are repaired before destination finalization. Induction now gives the exact bits. If the first true index is \(j\), only \(j\) through \(\min(m,j+B-1)\) can need repairs.

## Limits

ARGUED. Charge repair work by actual out-degree. A large chain cover can erase the gain. Resetting at every batch can cost \(B\) each time. I did not audit the string indexing or the final exponent optimization.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, no direct use. Pressure thresholds at successive couplings are not known to give certified implication chains.
- Faster nondeterministic finite automaton acceptance (2026-12-29) — ARGUED, untested beyond the paper's applications. Look for a small cover of the layered reachability graph. A large antichain of expensive rows kills the saving.
