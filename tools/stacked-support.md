---
name: Forcing common directions across incomplete moment orders
does: Certifies that every rival decomposition of bounded length must include all true projective directions.
use_when: Several binary forms have common nodes but unrelated weights and some degrees are absent.
kind: rigidity
field: Algebraic statistics
status: proved
checked: CHECKED by Codex — derived the rank implication and its complementary Jacobian by multiplicity counting.
source: https://hexagonmath.org/2612.09635v1 §§2–4, forced support and fixed anchor lemmas
found: 2026-12-28
---

## Statement

PROVED. For a finite set $R$ of integer degrees at least 2 observe
$y_{r,k}=\sum_{j=1}^n w_{jr} A_j^{r-k}B_j^k$, $0\le k\le r$, on distinct real projective directions $[A_j:B_j]$. Fix $N\ge n\ge2$. Form $W_{(r,i),j}=w_{jr}A_j^{r-N-i}B_j^i$ for $0\le i\le r-N$. If $W$ has rank $n$, any representation with at most $N$ directions contains all $n$. For fixed distinct nodes and free weights this holds generically if $T_N=\sum_{r\in R}(r+1-N)_+\ge n$.

## Why it works

Take a homogeneous polynomial $q$ of degree $N$ with linear factors for every rival direction, padding by factors avoiding the true points. Convolving each data row with its coefficients gives $W(q(A_j,B_j))_j=0$. CHECKED. To witness a full minor, choose a chart with finite nodes and assign disjoint column groups to orders, size at most $r+1-N$. Set weights to their group indicators. The minor is a product of Vandermonde determinants.

For $s$ distinct finite nodes with one pinned and $T_s\le s-1$, use disjoint groups of sizes $(r+1-s)_+$ among movable nodes. At indicator weights any row dependence of the parameter Jacobian defines polynomials of degree at most $r$ vanishing at all nodes by weight variation, with additional double roots at assigned nodes by position variation. Thus the map is generically onto locally.

## Limits

The two rank arguments concern free coefficients. Positivity, real source feasibility and simultaneous overlap require further constructions (§§3–4). I did not check all cancellation cases. A generic minor is no certificate for a specific singular input.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. As a diagnostic only, fit a finite family of transfer modes to several probes. Reject the finite-mode premise on finding higher Hankel rank. An invisible sector can remain even if the test passes. No direct gap implication.
