---
name: Bounding degrees by small integral invariants on frames
does: Convert a nonvanishing invariant with a unit-frame bound into a metric slope inequality.
use_when: A subspace can be encoded by a matrix and integral invariants are available on its orbit.
kind: bound
field: Arithmetic invariant theory
status: proved
checked: Place-by-place signs and the rank-three contraction bound by hand (Codex)
source: https://hexagonmath.org/2612.08047v1 §§4–5, Lemmas 12, 14, 18 and 20, pp. 8–12
found: 2026-12-26
---

## Statement

PROVED. Let $U$ have rank $n$ over the integers of a number field $E$, with Hermitian metrics at archimedean places, and let $F\subset\wedge^c U$ be saturated of rank $s>0$ with induced Gram determinant metric. Degree means the determinant-line degree of [flag-variation](flag-variation.md). On matrices $A:E^s\to\wedge^c E^n$ let $P$ be a homogeneous integer polynomial of degree $d>0$ invariant under $A\mapsto(\wedge^c g)Ak^{-1}$ for $g\in SL_n,k\in SL_s$. If $P$ does not vanish on the generic inclusion in bases and $|P(A)|\le B$ on all complex isometric frames, then
\[
 \deg F\le (cs/n)\deg U+(s/d)\log B .
\]

## Why it works

CHECKED. The general-linear character is $(\det g)^{cd/n}(\det k)^{-d/s}$ by scaling. In local integral bases the evaluation has absolute value at most one at every finite place. Use orthonormal bases at infinity. Summing logs with the product formula gives $(d/s)\deg F-(cd/n)\deg U\le\log B$.

For $n=5,c=2,s=3$ write the columns as $\omega_i$. Take the determinant of the map $(f_i\wedge f_j)\otimes\xi\mapsto f_i\otimes\iota_\xi\omega_j-f_j\otimes\iota_\xi\omega_i$, from $\wedge^2\mathbb C^3\otimes(\mathbb C^5)^*$ to $\mathbb C^3\otimes\mathbb C^5$. It is equivariant before taking determinants. A unit two-form has total squared contractions two. The three pairs give squared Hilbert–Schmidt norm 12, so the 15 singular values have product at most $(4/5)^{15/2}$.

## Limits

A vanishing invariant gives no bound. For rank-five frames in the same exterior square the paper uses CITED invariant generators and Kempf–Ness to transfer to a minimal two-parameter family. I did not replay the elimination or nonvanishing checks.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No use seen. Representation invariance alone does not produce a normalized, nonvanishing test or control a sum of contributions.
- André's exterior-power question (2026-12-26) — ARGUED. Search for integral covariants covering each semistable orbit. A common zero away from the null cone defeats a proposed list.
