---
name: Joint measurable completion of supporting allocations
does: Replace almost-everywhere incentive inequalities by everywhere valid Borel ones without losing joint capacity.
use_when: Selecting subgradients independently could use the same resource twice.
kind: construction
field: Convex analysis and mechanism design
status: proved
checked: CHECKED the dyadic modulus, joint cluster selection and deletion on exceptional slices
source: https://hexagonmath.org/2612.05831v2 §2 Lemma 1 pp. 4–5
found: 2026-12-22
---

## Statement

PROVED. On $([0,1]^m)^n$ with product Lebesgue measure let measurable bounded utilities $u_i$ and allocations $x_i\ge0$ satisfy $\sum_i x_{ij}\le1$ per item and $0\le u_i(t,z)\le t\cdot x_i(t,z)$ a.e., where $t$ is bidder $i$'s report and $z$ the rivals. Assume
$$u_i(t,z)\ge u_i(r,z)+(t-r)\cdot x_i(r,z)$$
for a.e. triple $(t,r,z)$. There are Borel representatives satisfying all these conditions for every argument. If the allocations are integral a.e. they may be chosen integral everywhere.

## Why it works

Average on joint dyadic boxes of side $s$, using the **same** rival variable for both comparisons. Errors are at most $2ms$ in support and $ms$ in the upper bound. This gives a uniform own-report modulus $\|t-r\|_1+2ms$. Dyadic differentiation and finite nets give uniform utility convergence on almost every rival slice. The uniform Cauchy test is Borel for these step functions. At each full profile select one joint cluster point of averaged allocations by nested first subcubes visited infinitely often. Capacity survives. At every good rival slice, use this subsequence at the supporting report against all test types. Zero utility and allocation for a bidder on its entire bad rival slice.

For integrality, retain rival slices where the mean uniform-norm distance to nearby menus on shrinking rival cells tends to zero. This holds a.e. by differentiation against a countable dense set of menus. A union bound gives nearby integral profiles simultaneously approximating all retained menus. A constant subsequence of the finite allocations proves feasibility at the limit. Choose the first feasible vector using rational test reports. Differentiability gives agreement a.e.

## Limits

Support is in own reports with rivals fixed. The deletion step requires a downward-closed capacity set and feasible zero. Independent cluster selections may fail. I did not verify the optimization built on this completion.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. No immediate transfer. Null-set repair for conditional gauge kernels cannot freely delete a component while preserving normalization. A natural use is continuum optimal auctions.
