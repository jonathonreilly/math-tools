---
name: Separating the cusp in a distance kernel
does: Remove polynomial terms from a high-mode compression and bound the linear cusp at inverse-square cost.
use_when: An integral kernel is analytic in squared distance apart from odd powers of distance.
kind: bound
field: Spectral analysis
status: proved
checked: Codex checked degree counting and both shifted primitive coefficients.
source: https://hexagonmath.org/2612.06585v2 §5 even-kernel vanishing and antiderivative bound
found: 2026-12-26
---

## Statement

PROVED. Let $Q$ project in $L^2[0,1]$ off polynomials of degree $<N$, $N\ge2$. For $d=|x-y|$, $U_r=T_r(2d^2-1)$ with Chebyshev $T_r$, and finite scalar sums $K=\sum a_r U_r+\sum b_r dU_r$ as an integral kernel,
$$\|QKQ\|\le\sum_{r\ge N}|a_r|+
\frac{2|b_0|}{(2N-1)(2N+3)}+\tfrac12\sum_{r\ge1}|b_r|.$$

## Why it works

CHECKED. Below total degree $2N$ one side of every monomial is killed. For $f=Qf$, the primitive $F$ starting at zero vanishes at both ends, so the distance form equals $-2\|F\|^2$. In the basis $p_n=P_n(2x-1)$ a primitive is $(p_{n+1}-p_{n-1})/[2(2n+1)]$. At most two terms overlap per output. Bounding their square by twice the sum of squares and using $\|p_j\|^2=1/(2j+1)$ gives the displayed constant. Other terms use row and column integrals of $1$ or $d$.

## Limits

Only the leading odd mode gets the improved cost here. The head-to-tail coupling still needs control for positivity of the complete operator. The paper's numerical Schur complements were not verified.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use seen. Tensoring the estimate over a growing slice loses the fixed dimension hypothesis. No Wilson kernel of this scalar form has been supplied.
- Riemann hypothesis (2026-12-26) — CITED, used in the tail of a finite-length Weil test. The other odd terms can dominate as length increases.
