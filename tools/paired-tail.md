---
name: Positive paired tails by indexed denominator cancellation
does: Certify positivity before specializing two independent monomials, even when denominator factors later coincide.
use_when: A difference of shifted alternating tails has positive specializations on only one apparent range of slopes.
kind: algebraic
field: Partition inequalities
status: proved
checked: CHECKED by the reader, the reusable subset identity for k at least two and the coefficient cone.
source: https://arxiv.org/pdf/2612.40125 §7.2, Theorem 7.1, Lemma 7.2 and subset expansion, pp. 77–79
found: 2026-12-26
---

## Statement

**PROVED** Here is the paired block for integers $k\ge2,j\ge0$. In independent variables $z,y$ put $Q=zy$, $B=\prod_{i\ge0}(1-zQ^i)(1-yQ^i)$, $M=2j+2$, $\xi_i=Q^{k+i}/z$ for $0\le i<M$, $U=\xi_{2j+1}$, $X=\xi_j^2$, $L=8j+6k-1$. Then
\[
\frac1B\left(\frac{1+U-X}{\prod_i(1+\xi_i)}
-z^L\frac{1+Uz^2-Xz^4}{\prod_i(1+z^2\xi_i)}\right)\in\mathbb Z_{\ge0}[[z,y]] .
\]
This compares pairs of neighboring terms in the two Ramanujan expansions in Lemma 7.2. Any positive integral powers of one variable may replace $z,y$.

## Why it works

**CHECKED** Put $v=Q^{k-1}/z$, $Y=Xz^4$, $d=(1-z)\prod_i(1-\xi_i)(1-z^2\xi_i)$, $P=\prod_i(1-\xi_i^2)(1-z^4\xi_i^2)$. Divide the parenthesis by $d$. On clearing denominators, each subset $I$ contributes $\prod_{i\in I}z^2\xi_i$ times
\[
([C]+U[C+2]-X[C+4])/P,\quad [r]=(1-z^r)/(1-z),\quad C=L-2|I|\ge7 .
\]
Since $X=Uv$, the numerator equals $[C]\,(1-Y)+U[C+2]\,(1-v)+Y[C-2]$. Dividing once more by $1-v$ leaves only nonnegative coefficients because $1-Y$ divides $P$ as a factor. Multiply by $(1-v)d/B$, a reciprocal product by **index**, before specializing.

## Limits

At $k=1$, $v$ has a negative exponent of $z$. The paper treats that edge separately. I did not audit its last small block or all other truncation formulas.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — A possible test for a signed character expansion would need indexed positive factors at every volume. First check the sign of a coupled recoupling block. Without such a factorization I see no direct use.
