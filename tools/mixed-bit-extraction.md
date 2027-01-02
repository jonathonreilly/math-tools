---
name: Simultaneous extraction from disjoint mixed differences
does: Finds a common zero of finite-group outputs while retaining lower-order constraints.
use_when: Individual coordinates can be varied, but their joint attainability and carries are unclear.
kind: counting
field: Additive combinatorics in arithmetic geometry
status: proved
checked: CHECKED by the reader for the digit polynomial, characteristic-function decay and Fourier normalization.
source: https://github.com/elliotglazer/cubic-rational-solubility/blob/3dbb8cdfbc3a904d3e6630cfb79b9e2b65cc8150/output/pdf/cubic-solubility-working-2026-12-22.pdf §9 Lemma 9.1 pp. 49–50
found: 2026-12-26
---

## Statement

PROVED. For independent fair bits let $W$ take values in a finite abelian 3-group $J$ of bounded order, $H\le J$. Modulo $H$, assume $W(0)=0$ and $W$ is a sum of functions each on boundedly many bits. For every character nontrivial on $H$, its additive phase on $W$ in $\mathbb Q/\mathbb Z$ must have the following decomposition. Select $1\le d\le d_0$ disjoint groups of bits. Apart from terms each missing some group, the phase is a sum of at least $R$ products of one bit from each group with coefficients of order three. These products have disjoint bit supports. Then $W=0$ occurs for all sufficiently large $R$ with uniform bounds as above.

## Why it works

CHECKED. For a quotient coordinate modulo $3^b$ write each summand as a nonnegative integer $u_i$. The coefficient of $t^{3^j}$ in $\prod(1+t)^{u_i}$ over $\mathbb F_3$ gives digit $j<b$ by Frobenius. At most $3^j$ factors contribute positive powers, so multiplying $1-\mathrm{digit}^2$ over all digits gives a bounded-degree $D$ indicator nonzero at the origin. A degree-$D$ multilinear polynomial nonzero on the cube has support fraction at least $2^{-D}$ by taking a nonzero first difference inductively.

Apply Cauchy–Schwarz once per selected group to bound the $2^d$ power of the phase average in modulus by the mixed-difference average. Each surviving product becomes zero with probability $1-2^{-d}$ and otherwise has fair sign. Its factor is $1-3/2^{d+1}$. Thus the error in Fourier inversion is at most $\max_{1\le d\le d_0}(1-3/2^{d+1})^{R/2^d}$. The remaining contribution is at least $2^{-D}/|H|$.

## Limits

Test all joint characters including the retained equations. Repeating one bit across products breaks factorization. The application needs independent copies from arithmetic data, not verified. This lemma does not prove the draft's finiteness hypothesis.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use seen. SU(2) centre signs have order two. Even a modified counting result would require an independent unbiased source under the interacting law.
