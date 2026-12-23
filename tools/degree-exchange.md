---
name: Bidegree exchange by two substitutions
does: Transfers a bounded amount of input degree between simultaneous polynomial products.
use_when: Two multiplication tensors share input slots and an extra family must change sides.
kind: algebraic
field: Tensor complexity
status: proved
checked: Coefficient extraction over arbitrary fields by Codex (hand check)
source: https://hexagonmath.org/2612.05793v1 §3.2, Lemma 3.2, pp. 11–12
found: 2026-12-22
---

## Statement

PROVED, finite identity isolated from the asymptotic argument. Use equal-length variable lists $u,v$ over any field. At common inputs $i$ take homogeneous $A_i(u),B_i(v)$ of degrees $a_i,b_i$ and at extra inputs take $C_j$ of degrees $c_j$. Put $U=\sum a_i,\ q=\sum c_j,\ V=q+\sum b_i$. To compute $\prod_i A_i(u)B_i(v)\prod_j C_j(v)$, first expand $\prod_i A_i(u-v)B_i(v)\prod_j C_j(u)$. Keep only terms transferring $z_i$ degrees from each $A_i$ into $v$ with $0\le z_i\le a_i,\ \sum z_i\le q$. Substitute $u\mapsto u+v$ and take bidegree $(U,V)$.

## Why it works

CHECKED. The second substitution cannot decrease $v$-degree, already $V-q+\sum z_i$. Without the pruning the two substitutions cancel on every common input. Projection keeps only the all-$v$ choice in the extra factors with coefficient one. Each retained tuple uses common widths $(a_i-z_i,b_i+z_i)$ with extras on the first side.

## Limits

This is a sum of products. Replacing it by one optimal transfer requires an asymptotic cost model paying negligible overhead for the number of tuples. I did not check the external spectral profile theory.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use seen. Polynomial degree transfer need not preserve positivity of a Wilson weight.
- Matrix multiplication exponent (2026-12-22) — ARGUED, open. Check whether a restriction respecting the tensor's factor grouping admits this exchange before applying a cost bound.
