---
name: Variance bounds from sparse moves
does: Convert an auxiliary reversible dynamics changing at most k observations per move into a variance bound with constant k.
use_when: Individual observations form invariant function spaces for a common generator whose own gap may be tiny.
kind: bound
field: Probability on fixed-margin arrays
status: proved
checked: CHECKED by Codex by hand using the inverse square root on the centered space.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Polynomial-Mixing-of-the-Switch-Chain-for-Every-Graphical-Degree-Sequence-September-25-2026/main.pdf §3, fixed block and random block lemmas, §4
found: 2026-12-22
---

## Statement

**PROVED** for the partition model below. **CHECKED** general finite form. On a finite probability space of full support take a connected reversible chain with nonnegative Laplacian $J$ (minus the generator). Suppose observations $S_i$ have the property that each space of functions of $S_i$ is $J$-invariant. On every positive-rate transition at most $k$ observations change. For any real $f_i=f_i(S_i)$,
$$\operatorname{Var}\left(\sum_i f_i\right)\le k\sum_i\operatorname{Var}(f_i).$$
Equivalently $\sum_i E[\cdot\mid S_i]\preceq kI$ on centered functions by synthesis and adjunction.

**PROVED** application with $k=2$. Take a uniform three-row binary array with any prescribed feasible row and column totals. The observations are its rows. **CITED** equivalent three-row inequality credited to Fu, Qin and Wang. The transferable step is the proof with an auxiliary label walk.

## Why it works

**CHECKED.** Center each function and set $u_i=J^{-1/2} f_i$ on the centered space. Invariance survives by polynomial interpolation on the finite spectrum. Edgewise Cauchy gives $\mathcal E(\sum u_i)\le k\sum\mathcal E(u_i)$ for $\mathcal E(u)=\langle u,Ju\rangle$. This cancels the entire auxiliary spectrum, however slow its smallest mode.

For the array discard constant columns. Assign single ones and single zeros separately to rows. Given block sizes these are independent uniform partitions. Swap two labels in one partition. The new block of row $i$ is determined by its old block and the labels. This proves invariance and at most two rows change.

For random sizes, the two sizes in row $i$ differ by a fixed signed amount. Their minimum $x_i$ has joint law proportional to $\prod_i 1/(x_i!(x_i+\alpha_i)!)$ at fixed total, where $\alpha_i$ is the absolute difference. Conditional row means depend only on $x_i$. Adjacent conditional totals of the other two counts couple by changing just one count by one. Indeed the one-coordinate likelihood ratio is increasing, and exchanging coordinates bounds the increment above by one under quantile coupling. For a top eigenvector of the Gram operator of the sum map on centered count functions, difference the equation $\lambda b_i(t)=E[\sum b_j\mid x_i=t]$ at the largest adjacent increment $M$. Then $|\lambda-1|M\le M$. The one-point case is automatic. Total variance combines both bounds without multiplying constants.

## Limits

A move depending on hidden variables may destroy invariance. Sparse changes alone are insufficient. With reducibility one has to condition on the components and also bound fluctuations of their means.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, untested. On a positive two-slice law for invariant observations, a bound with constant strictly below 2 would bound maximal correlation below 1. Test invariance under the putative auxiliary moves on a single plaquette trace. A staple involving the second slice can already violate it. Moves changing both slices give only the trivial 2. See the [paired projection method](projection-compensation.md).
- ARGUED (2026-12-22) · Untested. For switch mixing on directed graphs with forbidden entries, first test whether a label swap preserves every allowed row space.
