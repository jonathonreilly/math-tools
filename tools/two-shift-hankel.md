---
name: Two translates for a Hankel approximation
does: Turn two triangularly weighted low-rank fits into an unweighted Fourier-tail guarantee.
use_when: Antidiagonals are shortest exactly where approximation errors cost the least.
kind: comparison
field: Signal processing
status: proved
checked: Codex checked both wrap cases and a geometric-sequence obstruction by hand. Jet.cyclicShift also checks the determinant factorization over rationals in Lean.
source: https://arxiv.org/pdf/2612.35941v1 §5.1 Thm. 5.1, Eqs. (5.1)–(5.4), pp. 13–15
found: 2026-12-26
---

## Statement

PROVED. On $\mathbb Z/(2N-1)$ take complex $f$, unitary DFT, $1\le r\le N$. Form $H_{ij}=f(i+j)$, $0\le i,j<N$, truncate by a best rank-at-most-$r$ Frobenius approximation, then average each antidiagonal. Call the result $C(f)$. Write $h=N-1,\ T_h f(t)=f(t-h),\ m_t=N-|t-h|$ on canonical representatives. With $z=C(f),\ y=T_{-h} C(T_h f)$, set
$$
g(t)=\frac{m_t z(t)+m_{t+h}y(t)}{m_t+m_{t+h}} .
$$
Then $\|g-f\|_2^2\le(1+1/N)\sum_{j>r}|\hat f|_{(j)}^2$, sorting magnitudes in decreasing order.

## Why it works

CHECKED. Any sum of $r$ characters gives a rank-at-most-$r$ Hankel matrix even after translation. Orthogonal projection back onto Hankel matrices gives a weighted squared error bounded by that of the same Fourier truncation for each fit. Undo the translation before adding. For $t\le N-1$ the weights total $N+1$, thereafter $N$. Convexity on the left and Plancherel on the right give the factor.

## Limits

The result need not have Hankel rank $r$. It compares with a Fourier tail, not an arbitrary exponential fit. No iteration or noise stability follows directly.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Failed for naive wrapping of Euclidean-time correlators. For $N=2,\ f=(1,x,x^2)$ with $0<x<1$, the original Hankel determinant is zero but translation gives $x^3-1$. Even one massive mode fails the common rank-one test. A periodic Fourier observable would require a new spectral comparison.
