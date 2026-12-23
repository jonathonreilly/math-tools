---
name: Splitting fibre exponents between transverse lines
does: Builds many independent low-degree functions on a twisted grid by using two coordinates for each fibre variable.
use_when: A shear in one family of lines has large Frobenius degree but its conjugate has small degree.
kind: counting
field: Finite geometry
status: proved
checked: Reader checked the triangular basis, both degree budgets and the two fractions by hand. The general product formula below is a direct extension.
source: Right translations https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000193-non-sofic-hyperbolic-group/tex/complex.tex#L4-L33 | Vertex dimension estimate https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000193-non-sofic-hyperbolic-group/tex/vertex.tex#L19-L72
found: 2026-12-22
---

## Statement

PROVED · The note treats one and two fibre variables. CHECKED · Here is the same count for any \(m\ge1\). Let \(K=\mathbb F_{Q^2}\) with \(Q\) a power of two, \(q=Q^2\), \(\bar t=t^Q\). On \((x,y,z_1,\ldots,z_m)\in K^{m+2}\), vary \(x\) alone on the first family of lines. On the second replace \(y\) by \(y+s\) and \(z_j\) by \(z_j+p_j(x)\bar s\) with \(x\) fixed, where \(\deg p_j\le r_j\). For integers \(1\le A,B\le q\), the space of functions of degree \(<A,<B\) respectively on these lines has dimension at least
\[
\Big(\sum_{c\in\{0,\ldots,Q-1\}^m}(A-\sum_j r_jc_j)_+\Big)
\Big(\sum_{d\in\{0,\ldots,Q-1\}^m}(B-\sum_j d_j)_+\Big),
\qquad t_+=\max(t,0).
\]

## Why it works

CHECKED · Put \(w_j=z_j+p_j(x)\bar y\). It stays fixed along the second family. The function \(\bar z_j\) is fixed on the first family and affine on the second since \(\bar{\bar s}=s\). Use
\(x^a y^b\prod_j w_j^{c_j}\bar z_j^{d_j}\)
for nonnegative \(a,b\) within the two budgets. Holding \(x,y\) fixed, the factors in each \(z_j\) are monic of distinct degrees \(c_j+Qd_j=0,\ldots,q-1\). They form a basis on that fibre. Independence now follows from interpolation in \(x,y\). The two sums count the allowed \(a,c\) and \(b,d\) separately.

PROVED · At \(A=B=q/2\), the cases \(r=(1)\) and \(r=(1,2)\) give fractions at least \((1-2/Q)/4\) and \((1-5/Q)/4\) of all functions for \(Q=256\). CHECKED · Average each digit at \((Q-1)/2\) and discard the positive product of the two fractional losses.

## Limits

CHECKED · The change of coordinates depends on the fibre shear. Dropping the bar from the shear can charge a degree \(Q\) in the second budget. For large \(m\) or \(r_j\) retain the positive parts in the formula.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, no evident use. The digit basis depends on finite-field conjugation. It gives no bound on a positive integral over a continuous compact group.
