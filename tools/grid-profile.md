---
name: Reconstruction from leading forms on two product grids
does: Recover ordered Euclidean degree drops from one homogeneous vanishing space and compute the other degrees.
use_when: Two grids share coordinate alphabets across axes but their leading-form relations matter beyond dimension counts.
kind: algebraic
field: Polynomial interpolation
status: proved
checked: Codex checked the triangular basis, the mismatch cost and pair reconstruction including characteristic two.
source: https://hexagonmath.org/2612.09423v1 §§1–5 Theorems 1, 3 and 4
found: 2026-12-29
---

## Statement

**PROVED.** Let X,Y be distinct b-element subsets of any field, b≥1, and \(Z_r=X^r\cup Y^r\). Write \(L_n\) for degree-n forms that vanish on the specified set after adding lower total degree terms. Starting at \(R_0=P_Y,\ R_1=P_X-P_Y\) for monic node polynomials, take Euclidean remainders through the last nonzero one. For i≥1 let \(\ell_i=\deg R_{i-1}-\deg R_i,\ s_i=\sum_{j<i}\ell_j,\ a_i=b-s_i-\ell_i\). Then
\[
 \sum_{j=0}^{2b-1}h_j u^j v^{2b-1-j}\in L_{2b-1}(Z_2)
 \ \Longleftrightarrow\ h_{b+s_i+t}+h_{a_i+t}=0
 \quad(0\le t<\ell_i,\ \text{all i}).
\]
For every r≥2 and n, require all coefficients indexed by \(j\in[0,b)^r\) of sum n to vanish. Assign \(w(a_i+t)=2s_i+\ell_i\) for the same ranges of t, infinity elsewhere. For each j in this box with finite minimum \(\rho=\min_\nu w(j_\nu)\) and \(\sum j_\nu+\rho=n\), also require \(\sum_{\nu:w(j_\nu)=\rho} h_{j+\rho e_\nu}=0\). These tests characterize \(L_n(Z_r)\).

## Why it works

**CHECKED.** The cofactors \(S_i\) in \(S_iP_X\equiv R_i\bmod P_Y\) have degree \(s_i\) by the quotient recurrence. Monic versions of \(z^t R_i\) give matching data of degree \(a_i+t\), and \(z^tS_iP_X\) first splits those data at cost \(2s_i+\ell_i\) extra. Below the blocks use monomials and above both lists multiples of the monic least common multiple. All degrees occur once. Tensor products preserve leading monomials, so a mismatch must pay the cheapest split. Tied costs come from the same block and have the same nonzero scalar.

At n=2b−1 the two low indices must both be in that block. The high and low partners are disjoint pairs. Starting at s=0 find the sole low a such that \(h_{b+s}+h_a\) vanishes identically on the space. Advance s by b−s−a until s equals the codimension.

## Limits

Different alphabets on each axis require scalar weights before summing ties. The profile does not identify the nodes. I did not recheck the later classification of realizable profiles over finite fields.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · No direct use. Holonomies do not lie on two Cartesian grids with known node polynomials.
