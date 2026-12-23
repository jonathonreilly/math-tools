---
name: Isolating a boundary term by a doubled shift
does: Turn truncated shifts of a multivariate Hecke expansion into scalar multiples of one prescribed combination.
use_when: A half-line recurrence commutes with translation except at its bottom index.
kind: algebraic
field: Partition parity
status: proved
checked: Codex checked the four boundary cases and a tensor-product noncancellation witness
source: https://hexagonmath.org/2612.05886v1 §4, elimination lemma, local shift identity
found: 2026-12-22
---

## Statement

PROVED. Work over $\mathbb F_2$ in a tensor product over a finite set $S$ of algebras with basis $e_j$ for $j\ge0$, $e_i e_j=\sum_{t=|i-j|}^{i+j}e_t$, unit $e_0$. Write $E_i=\otimes_r e_{i_r}$, $L_m E_j=E_{j-m}$ with negative indices zero. For $D=\sum_{i\in I}E_i$ with $I$ finite nonempty form
\[
 \Lambda=(D\otimes D)\prod_{r\in S}(e_{r,1}\otimes1+1\otimes e_{r,1})
 =\sum_{i,j}\lambda_{ij}E_i\otimes E_j .
\]
Here $e_{r,1}$ acts only on factor $r$. For $m\ge0$ coordinatewise,
\[
 \sum_{i,j}\lambda_{ij}E_iL_m E_j
 =D\sum_{t\in I}\prod_r(1_{m_r=t_r+1}+1_{m_r=t_r>0}).
\]
The scalar vanishes if any $m_r=0$ and equals one somewhere.

## Why it works

CHECKED. In one coordinate $L_m(e_1 e_t)+e_1 L_m(e_t)$ vanishes for $m<t$ or $m>t+1$. At $m=t>0$ the $e_1$ terms cancel leaving $e_0$, at $m=t=0$ everything cancels, and at $m=t+1$ only $e_0$ reaches the boundary. Apply this on every factor of the second copy. Taking the lexicographically largest $t$ and $m=t+\mathbf1$ leaves exactly that term.

## Limits

The shift must act in the formal basis before specialization. Characteristic two cancels interior terms. The arithmetic restrictions on primes are separate from the identity.

## Tried on

- Yang–Mills (2026-12-22). ARGUED · No direct pressure use. SU(2) integer-spin multiplication has the same range of labels, but ordinary real weights lose the parity cancellation.
- Parkin–Shanks partition parity conjecture (2026-12-22). ARGUED · Open. Extracting prescribed parity combinations supplies no density-one-half estimate.
