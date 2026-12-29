---
name: Bounding box fibres by exclusion of polynomial paths
does: Converts a local obstruction over residue fields into a subpower bound on integer solutions.
use_when: A translated box has short monomials and no low-degree polynomial path through the relevant sites.
kind: counting
field: Diophantine geometry
status: conditional
checked: CHECKED by Codex — checked the separate-factor test and tiling exponent, without verifying the global height argument.
source: https://hexagonmath.org/2612.09620v1 §1, path test, §§2–5, clustered interpolation and comparison
found: 2026-12-28
---

## Statement

CITED assumption (V). For each smooth projective geometrically integral $Y/\mathbb Q$, reduced simple normal crossings divisor $D$, ample Cartier $A$ and rational $\eta>0$ assume
$$h_{K_Y+D}(y)\le N_D^{(1)}(y)+\eta h_A(y)+O(1)$$
on rational points off $D$ and a proper closed exceptional set, with logarithmic heights and one $\log p$ per prime of contact in a fixed good model outside a fixed finite set.

PROVED subject to (V). Take $n\ge1$, $q\ge2$, a translated integer box of positive side lengths $H_j$ (counts), $M=\prod H_j$, a finite coordinatewise down-set $\Lambda\subset\mathbb N_0^n$ containing each unit vector. For each $p^a\parallel q$ take a finite system mod $p^a$ supported on $\Lambda$. For $0<\epsilon\le1$, set $K=\lceil192n^3(1+|\Lambda|\max_{\nu\in\Lambda}|\nu|_1)/\epsilon\rceil$. Count simultaneous solutions such that at every $p\mid q$ all polynomial paths over $\overline{\mathbb F}_p$, coordinate degrees at most $K$, starting there and satisfying the reduced equations identically, are constant. Their number is
$$\ll_{\Lambda,\epsilon} M^\epsilon\min_{1\le L_j\le H_j,\;\max_{\nu\in\Lambda}L^\nu\le q}\prod_j H_j/L_j.$$
Here $L^\nu=\prod L_j^{\nu_j}$ and lengths $L_j$ are real.

## Why it works

Cluster interpolation fixes several local evaluations so a surviving displacement has a root of bounded multiplicity. Rescaling again would yield a forbidden polynomial path. In the divisor argument Frobenius multiplies degrees without increasing the number of distinct contact points. Holding common contact once for a tuple of maps yields a dimension contradiction. An auxiliary prime makes many sites coincide in reduction, and (V) charges that prime only once.

CHECKED. For $\prod_j P_j(x_j)=c$ with monic univariate factors of degrees $d_j\ge1$ and unit $c$, no nonconstant path is possible since each factor must be a polynomial unit. Use rectangular support. For $U=\prod H_j^{d_j}>q$ take $L_j=H_j^{\log q/\log U}$. The loss is at most $U/q$ since $M\le U$.

## Limits

Ineffective constants. Include inseparable paths. Neither existence of a path nor failure of the box budget forces a large fibre. I did not check (V), the resolutions or the source Lean dependencies.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No use seen. The height estimate supplies no uniform real integral bound.
