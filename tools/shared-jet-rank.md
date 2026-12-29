---
name: Rank ceiling for shifted jets at a common basepoint
does: Bound the rank of a weighted interpolation matrix by cutting between shared Taylor data and the remaining rows.
use_when: Several shifts of the same local germs appear to supply independent observations by volume counting.
kind: bound
field: Elliptic interpolation
status: proved
checked: CHECKED by Codex by factoring the low-order row space and minimizing the limiting quadratic
source: https://doi.org/10.5281/zenodo.25656334 §4, obstruction 2, equations (9)–(11), pp. 10–12
found: 2026-12-26
---

## Statement

PROVED. Let w₀,w₁,…,w_m be fixed positive integer weights, w=(w₁,…,w_m), H,H′≥0. Work over a characteristic-zero field. For each multi-index γ≥0 with w·γ≤H take a d_γ-dimensional coefficient space with a fixed linear map f_γ↦f_γ(u) into formal series. At each of K shifts choose a fixed m-vector of series g_j(u). Observe all coefficients of u^s X^α in
\[
\sum_\gamma f_\gamma(u)(X+g_j(u))^\gamma,\qquad w_0s+w\cdot\alpha\le H'.
\]
For every integer L≥0, with A(x)=#{α≥0 : w·α≤x}, the rank is at most
\[
\sum_\gamma\min(d_\gamma,L+1)+K\sum_{s>L}A(H'-w_0s).
\]
For m=1, d_γ=max(1,⌊(H−w₁γ)/w₀⌋), K>1 fixed and H′=H/√K, limsup of rank divided by domain dimension is ≤2/(1+√K).

## Why it works

CHECKED. Every row with s≤L factors through the same list of initial coefficients for each γ by the Cauchy product. Count later rows without discount. Put L=⌊θH/w₀⌋. Dividing by H²/(2w₀w₁), the two terms tend to 2θ−θ² and K(1/√K−θ)² for 0≤θ≤1/√K. The minimum is at θ=1/(1+√K).

## Limits

This is an upper bound. Equality in examples and rank recovery at independent basepoints are reported tests. If local germs of f change with j, the shared factorization requires a new proof. No use made of the cited period claims or computer tables.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. An audit for proposed source interpolation. If several shifts merely reweight the same jets, compare the required rank with this ceiling first. Distinct boundary states changing the germ kill the shared-input hypothesis. No current application established.
