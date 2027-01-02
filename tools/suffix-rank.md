---
name: Suffix ranks for concentration in a moving window
does: Bound the maximum number of random subset sums in any fixed-width interval using ranks across scales.
use_when: Independent coordinates have different concentration scales and many candidate sums share terms.
kind: concentration
field: Probabilistic number theory
status: proved
checked: Pivot order, affine cube bound and moment inequality by Codex (hand check)
source: https://hexagonmath.org/2612.09526v1 §6, moving interval and many close sums
found: 2026-12-29
---

## Statement

PROVED mechanism, CHECKED finite version. Take independent real variables in $J$ disjoint ordered blocks of finite sizes. For each block $j$ allow $M_j\ge1$ binary rows of its size. A choice concatenates one allowed row from each block and takes its dot product with the variables. Fix $k\ge2$, $C>0$. Suppose each variable of block $j$ has probability at most $p_j$ in any interval of length $2C(k-1)!$. Let $N$ be the maximum number of choices with sums in any interval of length $C$. Then
$$E N^k\le c_k^J\sum_{k-1\ge r_1\ge\cdots\ge r_J\ge r_{J+1}=0}
\prod_{j=1}^J M_j^{1+r_j}p_j^{r_j-r_{j+1}},\qquad c_k=2^{k+k^2}.$$

## Why it works

CHECKED. Count ordered $k$-tuples including repetitions within $C$ of their first sum. This dominates the largest occupancy to power $k$ without a union over centers. Subtract the first row. Take $r_j$ to be the rank on blocks $j$ through $J$. Select independent columns from right to left, then select rows to make an invertible minor of size $r_1$. Conditional on nonpivots, the inverse sends the constraint box into intervals of the stated length by the cofactor bound and integer determinant. There are $r_j-r_{j+1}$ pivots in block $j$.

In each block choose affine basis rows by a subset of the $k$ positions. Their number is at most $1+r_j$. The affine span injects into $r_j$ coordinates or fewer, so contains at most $2^{r_j}$ binary rows. This accounts for the stated constant even in rank zero. With $p_j$ proportional to $L^{-(j-1)/J}$ the probability power is $L^{-\sum_{j=2}^Jr_j/J}$.

## Limits

Independence after conditioning matters. Reusing this for dependent draws requires a separate comparison theorem. I did not audit the prime distribution estimates.

## Tried on

- Yang–Mills (2026-12-29), ARGUED, untested. Could bound multiplicities in a moving energy window for independent block energies. Test for equal energies enforced by gauge constraints. Conditional atoms of mass one erase the pivot gain. This alone gives no exclusion of low modes.
