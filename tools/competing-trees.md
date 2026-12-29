---
name: Two trees that defeat shared depth quotas
does: Build two separate many-hit path covers for which even one hit per path is impossible under shared quotas.
use_when: You need an integral obstruction despite large local multiplicities and a feasible fractional mixture.
kind: counterexample
field: Combinatorial optimization
status: proved
checked: CHECKED by Codex — reconstructed the phase count, pruning and projection, and the fractional corollary. No full packing audit.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Additive-hardness-and-unbounded-configuration-gaps-in-bin-packing-September-24-2026/Additive-hardness-and-unbounded-configuration-gaps-in-bin-packing-September-24-2026.pdf §2, competing trees lemma, applied in §6 under coverage and forced side
found: 2026-12-26
---

## Statement

**PROVED.** For any integer \(d\ge1\) there exist two finite rooted trees with every leaf at the same depth \(L\ge1\), and positive integer budgets \(p_1,\ldots,p_L\). In each tree separately one can mark at most \(p_j\) vertices at every depth \(j\ge1\) and meet every root-to-leaf path at least \(d\) times. If the two trees share those same per-depth budgets, every marking misses a complete path. Roots are ineligible throughout.

## Why it works

**CHECKED.** Grow one parent tree for \(2d-1\) phases starting from a root. If there are \(N\) current leaves, add \(N\) levels with fresh budgets \(p_j=2^{j-1}\) in local numbering. At leaf \(i\) grow \(2^i\) disjoint branches of length \(i\), half ending red and half blue. For \(i<N\) give **each** endpoint \(1+\sum_{j>i}p_j\) disjoint continuations of length \(N-i\). No other vertices receive colors.

From any unmarked leaf reachable without marks, the first \(i\) budgets sum to \(2^i-1\), leaving a branch free. The remaining budgets leave a continuation free. Thus some complete path always escapes. Yet each path has \(d\) endpoints of one color. Keep in one copy the union of paths with at least \(d\) reds, and in another the analogous blue paths. Preserve every level. A retained leaf has a unique ancestral path, so pruning creates no new paths. The retained color marks meet the individual quotas. Projecting any shared marking back by union could only save cost, a contradiction.

**CHECKED consequence.** Assign weight \(1/2\) to each separate mark. Shared budgets hold and every path receives at least \(d/2\). The integral optimum for the minimum path count is zero.

## Limits

The depth and branching become enormous. The construction is finite for fixed \(d\) and offers no efficient size bound in \(d\). In the packing application, each short interval must touch at most one cell of its assigned depth across both trees.

## Tried on

- **ARGUED — SU(2) multiscale estimates (2026-12-26), worked as an abstract counterexample only.** Separate budgets for two classes of bad block histories cannot be pooled on the strength of path multiplicity alone. Check whether the actual proof adds weights linearly or requires one integral selection. Linear accounting escapes the counterexample.
- **ARGUED — Firefighter problem on trees (2026-12-26), untested.** Test resource augmentation for depth-dependent capacities. Unit capacities and bounded degrees are outside this construction.
