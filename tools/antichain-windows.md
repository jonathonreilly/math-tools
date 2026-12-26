---
name: Conditioning a tensor product on a whole layer of windows
does: Reduce per-coordinate amplification of an additive volume error from a power of the window count to linear growth for a fixed number of factors.
use_when: A central block is representative, but isolating just one product block wastes almost all the rows.
kind: comparison
field: Multilinear algebra
status: proved
checked: CHECKED a finite positive definite version via triangular factorization and verified the layer count. The two-place metric comparison is not independently checked.
source: https://hexagonmath.org/2612.07056v2 §28.3 Proposition 28.3 pp. 158–161, §28.5 pp. 163–164 and the sampling argument in §30.3
found: 2026-12-26
---

## Statement

PROVED in the paper's volume formalism. CHECKED finite matrix version. For $b\ge1$ take Hermitian positive definite matrices $C_i$, each in $P$ ordered square blocks of equal size $m_i$, indexed from zero. Let $S_{i,q}$ be the Schur complement at block $q$ after eliminating blocks below $q$ in the leading prefix through $q$. Put $C=\bigotimes_i C_i$. For a down-set $L$ in the coordinatewise product order and a disjoint antichain $U$ with $L\cup U$ a down-set,
$$C_{UU}-C_{UL}C_{LL}^{-1}C_{LU}=\bigoplus_{z\in U}\bigotimes_i S_{i,z_i}.$$
For even $P\ge2$, take $L=\{\sum z_i<bP/2\}$ and $U$ the equal-sum layer $\sum z_i=bP/2$ restricted to $\lceil P/3\rceil\le z_i\le\lfloor2P/3\rfloor$. Then $P^b/|U|\le (6b)^{b-1}P$.

In particular, if two systems' natural log determinants per original dimension on each of $L,L\cup U$ differ by at most $\epsilon$, their layer log determinants per retained dimension differ by at most $2(6b)^{b-1}P\epsilon$. If each factor's central normalized log determinant varies by at most $\eta$ from its middle value in each system, the middle product discrepancy costs at most another $2b\eta$.

## Why it works

CHECKED. Factor each $C_i=L_i D_i L_i^*$ with block unit lower triangular $L_i$ and block diagonal $D_i$ formed by its successive Schur complements. The tensor of the triangular factors only connects comparable indices. Restriction to a down-set retains every contributing predecessor. On the last incomparable layer its diagonal block is the identity, giving the formula. Equivalently take the difference of two prefix log determinants. Normalized log determinants add on tensor products and average on equal-size direct sums. To count, choose the first $b-1$ coordinates within $\lfloor P/(6b)\rfloor$ of $P/2$, then complete the sum. Each free coordinate has at least $P/(6b)$ choices.

PROVED in the application. Prefixes are Fourier windows from cyclic samples. The paper compares entire full-rank row systems and subtracts single-factor costs, requiring two-sided estimates for the subtractions.

## Limits

CHECKED. An arbitrary correlated covariance need not split on the layer. With $P=b=2$ a nonzero covariance between $(0,1)$ and $(1,0)$, independent of the prefix, survives conditioning. A mean-volume estimate also cannot rule out an exceptional eigenmode. The constant grows rapidly with $b$.

## Tried on

- Yang–Mills mass gap (2026-12-26) · ARGUED, untested for a blocked Gaussian comparison. With four axes held fixed, try taking a whole layer of boundary frequency windows when comparing determinants. First condition the quadratic fluctuation matrix on its lower windows. A surviving off-diagonal block between incomparable windows invalidates the exact formula. A perturbative substitute would need a uniform estimate on their combined log determinant, followed by a nonabelian argument.
