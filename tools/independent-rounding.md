---
name: Rounding on independent fractional rows
does: Round a balanced allocation with at most linear additive loss in every internal edge count.
use_when: Several quadratic costs must be controlled simultaneously while all column totals stay fixed.
kind: bound
field: Graph partitioning
status: proved
checked: CHECKED by Codex by counting constraints and inducting on residual independence number.
source: https://arxiv.org/pdf/2612.40887v1 §4.2 Lemma 4.4, pp. 13–14
found: 2026-12-26
---

## Statement

PROVED. For a finite simple triangle-free graph on $n$ vertices and $k\mid n$, $k\ge1$, let $P$ be a nonnegative vertex-by-$k$ matrix with row sums one and column sums $n/k$. There is a partition into sets $V_j$ of size $n/k$ with
\[
 e(V_j)\le \sum_{uv\in E}P_{uj}P_{vj}+(k-1)(2k+1)n/k
\]
simultaneously.

## Why it works

CHECKED. On $2k-1$ independent rows each with two positive entries, transfer a free signed amount between those two entries. All edge costs are affine since no edge joins moving rows. Preserve $k-1$ column totals and $k-1$ costs, then choose the sign of a nonzero null vector to avoid increasing the last cost. Move to the first zero. Iterate until the fractional graph has independence number at most $r=2k-2$. A triangle-free graph with that parameter has at most $r(r+3)/2$ vertices by deleting a vertex and at most $r$ neighbors, reducing the parameter by one. Fill remaining integer quotas arbitrarily. Each added vertex contributes at most $n/k$ new internal edges.

## Limits

Useful for fixed $k$ with larger than linear slack. Exact extremal thresholds require more work. Edges between moving rows give second-order terms of uncontrolled sign.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, no use seen for the pressure bound. Additive errors proportional to the number of sites would swamp the target.
