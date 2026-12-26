---
name: A cell cap from local optimality of matched labels
does: Convert swap optimality into a linear collision penalty for every off-diagonal unit of a contingency table.
use_when: Two partitions are compared after relabeling and nearly intact blocks could dominate the count.
kind: counting
field: Random graph colouring
status: proved
checked: Swap bound, equality example and finite split of the energy by hand (Codex)
source: https://hexagonmath.org/2612.08071v1 §5.1, Theorem 5.1 and equations (38)–(39), pp. 29–30
found: 2026-12-26
---

## Statement

PROVED. Let $M$ be a nonnegative square matrix with row sums $a_i$, column sums $b_j$, relabeled so the diagonal sum cannot be increased by any transposition. Then $3m_{ij}+m_{ji}\le a_i+b_j$ for $i\ne j$. In a column $j$, suppose off-diagonal entries at most $h$ carry mass $e$ and the rest carry mass $c$. Take $s$ bounding all row and column sums. Then
\[
 \frac{b_j^2-\sum_i m_{ij}^2}{2}
 \ \ge\ \frac{b_j+m_{jj}-h}{2}e
 +\frac{b_j+m_{jj}-2s/3}{2}c.
\]
In particular for equal margins $s$ the left side is at least $s(b_j-m_{jj})/6$, without choosing a split.

## Why it works

CHECKED. A diagonal swap gives $m_{ij}+m_{ji}\le m_{ii}+m_{jj}\le a_i+b_j-2m_{ij}$. Bound each off-diagonal square by its cap times its mass, then factor $b_j^2-m_{jj}^2$. The matrix with rows $(1,2),(0,1)$ ties under swapping and attains $3m_{12}=a_1+b_2$. In a partition overlap the left side counts unordered pairs together only in the second partition. PROVED application. A threshold far below the margin leaves a larger charge on the numerous small entries, while the weaker uniform charge suppresses the choice of locations of large entries.

## Limits

Near balance matters for a positive uniform charge. The cap uses swap optimality only. An allowed gain $\epsilon$ adds $\epsilon$ to the right of the cell inequality. I did not check the full entropy sum for the near-identity cluster.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use. A relabeled partition of slow modes could be tested for stability under matching. A diffuse Haar distribution with no preferred finite labels gives no collision penalty for the physical kernel. Untested.
