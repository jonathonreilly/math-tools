---
name: Weighted duality over finite rings by integer minors
does: Computes every cut rank from one projection even over non-Frobenius rings.
use_when: A code has an integer generator matrix, half rank and an invertible diagonal moment cancellation.
kind: algebraic
field: Coding theory
status: proved
checked: Codex verified the Smith-form counting identity and the cube weights
source: https://hexagonmath.org/2612.05863v1 §2, Theorem 2.1(1), pp. 6–7
found: 2026-12-22
---

## Statement

PROVED for the cube · CHECKED generalization. Let \(G\) be an integer \(r\times2r\) matrix containing a unimodular maximal minor. Reduce over a nonzero finite commutative ring \(R\) with identity and let \(C\) be the row code. Suppose \(D\) is invertible diagonal over \(R\) and \(GDG^t=0\). Then \(CD=C^\perp\), and the real rank of the indicator matrix with rows indexed on coordinates \(X\) and columns on \(X^c\) equals \(|\pi_X C|^2/|R|^{|X|}\).

For the source example take \(M=t+1,\ t\ge2\), columns \((1,v)^t\) at \(0,e_j,\mathbf1-e_j,\mathbf1\) with weights \(t-1,-1,1,-(t-1)\) respectively. Require \(t-1\) invertible.

## Why it works

CHECKED · The unimodular block gives \(|C|=|C^\perp|=|R|^r\), upgrading inclusion to equality. Use integer Smith form on \(G_X\). For each diagonal \(a\), \(|aR|\,|\mathrm{Ann}(a)|=|R|\), hence \(|(\pi_X C)^\perp|=|R|^{|X|}/|\pi_X C|\). This counts dual words supported in \(X\). Unit weights preserve support. Divide \(|C|\) by this count to find \(|\pi_{X^c}C|\), then use the coset rank \(|\pi_X C||\pi_{X^c}C|/|C|\). The cube weights kill constants by pairing, linear terms by \(-1+(M-1)-(t-1)=0\), and mixed quadratic terms by \(M-2-(t-1)=0\).

## Limits

Integer origin matters to this proof over an arbitrary ring. A nonunit endpoint invalidates the counting shortcut. I did not reproduce the chamber enumeration or quadrature.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No direct use seen. A finite center-sector calculation omits the nonabelian fluctuations whose weights dominate the unresolved estimate.
