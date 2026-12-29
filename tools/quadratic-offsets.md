---
name: A Gram bound for quadratic offsets
does: Converts averaged linear progression cancellation into a mean-square bound across translated quadratic arguments.
use_when: A fixed hard correlation can be perturbed by shifting the cell index in just one quadratic weight.
kind: bound
field: Analytic number theory
status: proved
checked: CHECKED by Codex by a change of summation and operator duality.
source: https://hexagonmath.org/2612.07640v1 §5, Lemma 5.2 and §8.2, pp. 10 and 19–20
found: 2026-12-28
---

## Statement

**PROVED** in the application, stated here with the required estimates exposed. Let \(P(x)=ax^2+bx+c\) have integer coefficients with \(a\ne0\), \(I,R\) finite sets of integers, and \(f\) finitely supported on \(\mathbb Z\). Put \(V_r(m,y)=f(y+P(m+r))\) on \(I\times\mathbb Z\). For each \(r\ne s\in R\) suppose
\[
\sum_{d\in\operatorname{supp} f}
\left|\sum_{m\in I} f(d+2a(s-r)m+(s-r)[a(r+s)+b])\right|\le E_{rs}.
\]
Then for any square-summable \(T\) on this domain,
\[
\sum_{r\in R}|\langle T,V_r\rangle|^2\le
\left(|I|\|f\|_2^2+\|f\|_\infty\max_r\sum_{s\ne r} E_{rs}\right)\|T\|_2^2 .
\]

## Why it works

**CHECKED.** Translate \(y\) to \(d=y+P(m+r)\) in the Gram entry. The quadratic terms cancel, leaving a nonzero linear step. Sum in \(m\) before absolute values. The diagonal is exact and the largest absolute row sum bounds the Gram norm. Duality yields the assertion.

**PROVED application.** Group rows by a rounded fourth-root index. For fixed carry \(K\) and digit column \(j\), take \(P(s)=(3s+j)^2-K(3s+j)\). Move the input-prime condition into a common \(T\) before varying the offset. Center the prime digit weight by its short Ramanujan expansion so that progression averages cancel. The paper also saves a logarithm on \(\|T\|_2^2\) by sieving pairs within each cell.

## Limits

**CHECKED.** A small exceptional set may contain offset zero. No fixed-offset prime asymptotic follows. The short-interval input and all Type II estimates were not independently checked.

## Tried on

- **Yang–Mills (2026-12-28), ARGUED.** No direct use without a common weight across offsets and a summable Gram bound. Averaging nearby box sizes cannot silently change the prescribed coupling.
- **Prime last digits in neighboring bases, PROVED scope.** The perturbation result leaves the original 15 to 14 to 13 prediction open.
