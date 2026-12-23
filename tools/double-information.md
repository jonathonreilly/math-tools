---
name: Two information sets by shortening a rank obstruction
does: Convert a rate-half linear code to an invertible systematic parity map without decreasing absolute distance.
use_when: Two disjoint information sets are needed and a reduction in dimension is acceptable.
kind: construction
field: Coding theory
status: proved
checked: Codex checked the dimension drop, distance preservation and stopping bound.
source: Hexagon 2612.05923v1 [§2.1, Lemma 2.1](https://hexagonmath.org/pdf/2612.05923v1#page=5)
found: 2026-12-22
---

## Statement

PROVED. From a full-rank generator of a linear $[2n,n,d]_q$ code, $n\ge1$, one can deterministically construct in polynomial time an invertible $k\times k$ matrix $A$ over $\mathbb F_q$, $\max(1,d-1)\le k\le n$, with
$$\min_{x\ne0}(\mathrm{wt}(x)+\mathrm{wt}(Ax))\ge d.$$

## Why it works

Replace zero generator columns by nonzero ones. CITED matroid union for two copies of the column matroid gives either disjoint bases or a witness $S$ in the column set $J$ with $|J\setminus S|+2r(S)<2n$. In the first case put the two bases consecutively and row-reduce to $[I\mid A^\top]$. Otherwise retain words vanishing on $S$ and delete those positions.

CHECKED. Shortened dimension $n'=n-r(S)$ is positive and strictly smaller because the witness is nonempty and no column is zero. Retained words keep their weight. Length $|J\setminus S|<2n'$ allows padding by nonzero columns, which cannot lower minimum distance. Repeat. At the end puncturing $d-1$ positions must preserve injectivity, giving $k\ge d-1$.

## Limits

This may change the code and its length. It does not produce two bases inside every original generator. The cited matroid union algorithm was not implemented here.

## Tried on

- **Yang–Mills (2026-12-22)** ARGUED, no direct use. Restricting to configurations vanishing on specified sites changes the Wilson ensemble, with no distance-like monotonicity.
