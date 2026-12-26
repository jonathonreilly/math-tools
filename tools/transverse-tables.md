---
name: Three shuffles reduced to a sum of contingency tables
does: Identify the full variation error of row–column–row randomization with a finite table convolution.
use_when: Two equipartitions intersect in equal cells and exact within-part uniformization is available.
kind: comparison
field: Probability on permutations
status: proved
checked: Recounted double cosets, factorial weights and the independence of the middle tables (Codex, by hand)
source: OpenAI 238 [§6, three rounds on transverse partitions](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Conditional-permutations-in-a-revealed-switching-environment-September-26-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED for the paper's fixed $K=8$. CHECKED identity for any integers $K\ge1,\ K^2\mid n,\ n>0$. Two partitions into $K$ parts have all intersections of size $n/K^2$. Independently permute uniformly in each row, each column, then each row again, with all rounds fresh. For $K\mid M$, let $p_M$ put mass

$$
 \frac{((M/K)!)^{2K}}{M!\prod_{ij}x_{ij}!}
$$

on each nonnegative integral $K\times K$ table with every margin $M/K$, zero elsewhere. The output TV distance to uniform on $S_n$ is exactly
$\frac12\sum_x|p_{n/K}^{*K}(x)-p_n(x)|$, using **additive** convolution. The manuscript also proves convergence to zero for $K=8,\ n=2^d,\ d\to\infty$.

## Why it works

CHECKED. The outer permutations make both laws constant on each fiber of the row-to-row count matrix. Counts classify fibers up to the two row actions by first aligning input destinations then aligning the output names. Under uniform permutations each input row can allocate its names in $(M/K)!/\prod_jx_{ij}!$ ways, followed by arbitrary orders within target rows. In the middle round every column sees fixed balanced margins. Conditional on the first round its table has the same law for every realization. Column tables are therefore independent even unconditionally.

## Limits

ARGUED. Unequal intersections change the middle margins. A central limit theorem for rescaled counts does not alone imply TV convergence on a lattice. I checked the exact reduction, not the manuscript's local limit error. If each of the three full rounds is approximated uniformly in the incoming state within TV $\epsilon_i$, the additional cost is at most $\sum_i\epsilon_i$ by successive replacement.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, no direct use. Replacing a boundary field by flux counts would require conditional uniformity within each fiber. Two holonomies with equal coarse labels and different plaquette action defeat literal uniformity.
