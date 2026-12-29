---
name: Coprime half-sums for cyclic dilation
does: Realize prescribed primitive shapes as cycles of a product-remainder recurrence after one common rescaling.
use_when: A homogeneous modulus leaves a free scale but neighboring congruences share factors.
kind: construction
field: Elementary number theory
status: proved
checked: CHECKED by hand including the last two sums and the smallest period allowed.
source: https://doi.org/10.5281/zenodo.25652140 pp. 1–2, Lemmas 2–3 and Theorem 1
found: 2026-12-26
---

## Statement

PROVED. For cyclic odd positive integers \(a_i\), assume adjacent entries coprime, the half-sums \(m_i=(a_i+a_{i+1})/2\) odd and pairwise coprime, and \(a_{i+2}<a_i+a_{i+1}\). Some odd \(s>0\) realizes \(u_i=sa_i\) with \(u_{i+2}=u_i u_{i+1}\bmod(u_i+u_{i+1})\).

For every \(N\ge3\) use offsets \(0,1,\ldots,N-2,2N\), set \(M=2(4N)!\), \(T>2N\) integral and \(a_i=1+2M(T+c_i)\). This gives infinitely many primitive shapes of exact period \(N\) up to rotation.

## Why it works

PROVED. Solve \(sa_ia_{i+1}=a_{i+2}\pmod{m_i}\) and \(s=1\bmod2\) by CRT. Parity restores the missing factor two. Multiplying the remainder equation by \(s\) restores the scale.

CHECKED. The adjacent offset sums are the odds through \(2N-5\), then \(3N-2,2N\), distinct even at \(N=3\). All positive differences within either offset list divide \(M\). A common divisor of two numbers \(1+Dx\) and \(1+Dy\) divides \(x-y\) and is prime to \(D\). Apply with \(D=2M,M\) respectively to entries and half-sums. The largest entry is less than twice the smallest. Distinct entries force the period and the increasing minimum distinguishes rotations.

## Limits

Normalization need not preserve the recurrence. The construction gives no bound for eventual periodicity from arbitrary seeds. The cited Lean project was not replayed.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No use seen. Freely choosing the scale to meet congruences has no counterpart on the prescribed coupling trajectory.
