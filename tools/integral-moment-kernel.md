---
name: An integral spectral operator for weighted Apéry kernels
does: Insert arbitrary polynomial weights into a truncated bilinear moment without losing prime-power precision.
use_when: Shifts have singular denominators on the target residue disk but the spectral parameter acts triangularly on a monic basis.
kind: algebraic
field: Arithmetic special functions
status: proved
checked: Codex checked the lowering coefficient, endpoint cancellation and diagonal order of operations
source: https://hexagonmath.org/pdf/2612.08013v1 §2 and §12.1, Theorem 12.1, pp. 69–70
found: 2026-12-26
---

## Statement

PROVED. For an odd prime \(p\) let
\[
\Phi_k(x)=\prod_{r=0}^{k-1}(x-1-2r(r+1)),\quad P_k=\Phi_k/(2^k(k!)^2),\quad
v_n=\sum_{k=0}^n {n\choose k}{n+k\choose k}P_k.
\]
On the integral monic basis set \(L\Phi_k=(2k+1)^2\Phi_k+8k^4\Phi_{k-1}\), omitting the last term at zero. Put
\[
G=\frac{\Phi_p}{2^p((p-1)!)^2},\quad
H=1+\sum_{k=1}^{p-1}(-1)^k(p/k-p^2/k^2)P_k,\quad
B(x,y)=\frac{G(x)H(y)-H(x)G(y)}{x-y}.
\]
For **every** \(F\in\mathbb Z_p[Z]\), coefficientwise modulo \(p^4\),
\[
\sum_{n<p}(2n+1)F((2n+1)^2)v_n(x)v_n(y)
\equiv p{2p\choose p}F(L_y)B(x,y).
\]
Apply the operator before substituting \(y=x\).

## Why it works

CHECKED. In the normalized basis the lower coefficient becomes \(4k^2\). The consecutive binomial-product ratio \((n-k)(n+k+1)/(k+1)^2\) therefore gives eigenvalue \((2n+1)^2\). The monic basis keeps all iterates integral. PROVED. The recurrence \((n+1)^3 v_{n+1}=(2n+1)(n(n+1)+x)v_n-n^3v_{n-1}\) telescopes the unweighted kernel to the same divided determinant with \(G,H\) replaced by \(p^2v_p,v_{p-1}\), and prefactor \(p\). Pairing \(1\pm p/j\) gives \(v_{p-1}\equiv H,\ p^2v_p\equiv p^2+\binom{2p}pG\bmod p^3\). CHECKED the constant \(p^2\) contributes only \(p^2(H(y)-H(x))\), zero at this precision. Division by monic \(x-y\) preserves the error ideal.

## Limits

No division by a small numerical difference. Changing the sequence requires an integral spectral operator and a separate endpoint approximation. Higher digits and the paper's counterexample classification were not audited.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED No direct use seen. Integrality preserves congruences but gives no real trace bound.
- Supercongruences for other Apéry recurrences (2026-12-26) · ARGUED untested. Reject the direct adaptation when the first lowering coefficient has a denominator divisible by the prime.
