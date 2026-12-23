---
name: Positive polymer expansion by a negative scalar gas
does: Reexpress small signed connected operators as positive terms with scalar coefficients.
use_when: Disjoint enlarged supports factor and each connected coefficient is small in norm.
kind: construction
field: Statistical mechanics
status: proved
checked: Scan author checked the product-state purity obstruction
source: Hexagon 2612.04110v1 [Dave Goel, Theorem 5.1 and (5.1)–(5.2)](https://hexagonmath.org/pdf/2612.04110v1) [2026-12-19 L247–259](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-19-astra63.md#L247-L259)
found: 2026-12-19
---

## Statement

On a finite graph with closed neighborhoods of size at most $D$, let polymers be connected nonempty sets, compatible when disjoint and nonadjacent. Suppose compatible Hermitian $K_P$ commute and $\|K_P\|\le a^{|P|}/2$, $a=10^{-12}/D$. Write $Z_U$ for the sum over compatible families in $U$ of products of $K_P$, $z_U$ for the same sum with activities $-a^{|P|}$. Then $z_U>0$ and $Z_U=\sum_F z_{U\setminus N[F]}\prod_{P\in F}a^{|P|}(I+a^{-|P|}K_P)$, with $N[F]$ the closed neighborhood of the union.

## Why it works

Expand each factor as a positive term minus a scalar. In the deletion recursion at a site, each size-$s$ polymer requires at most $Ds$ smaller deletions. Inductively these cost $(1-4a)^{-Ds}\le e^s$ and there are at most $(4D)^{s-1}$ choices. Thus the scalar ratio differs from one by at most $ea/(1-4Dea)<4a$.

## Limits

For range-$R$ two-dimensional spins with commuting background and per-site norm sums $J,\lambda$, the cited sufficient smallness is $\beta\lambda e^{\beta J(2R+1)^2}\le\log(1+a/2)$ with $D=(12R+1)^2$.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open after exact local integration. No such bound for isotropic Wilson weights. Even a product of maximally mixed $d$-state spins has purity $d^{-N}$.
