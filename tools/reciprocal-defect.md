---
name: Reciprocal-root obstruction to an idempotent
does: Extract a fixed point of squaring from a recurrence and identify exactly which frequency pairs can obstruct it.
use_when: Iterates of a quadratic map obey a common linear recurrence but squaring an average need not commute with averaging.
kind: algebraic
field: Nonassociative algebra
status: proved
checked: CHECKED by the reader, finite transients, repeated roots and the projection formula.
source: https://arxiv.org/pdf/2612.40168 §7, Theorem 7.1, pp. 17–18 and §3, Lemma 3.3
found: 2026-12-26
---

## Statement

**PROVED** In a finite-dimensional commutative algebra over a characteristic-zero field let $\omega$ be a nonzero multiplicative linear functional. For all $\omega(x)=1$ put $s_0=x,\ s_{n+1}=s_n^2$. Assume $C(E)s=0$ for the forward shift, with $C(T)=(T-1)B(T)$ and $B(1)\ne0$. Define $c(x)=(B(E)s)_0/B(1)$. Over a splitting field decompose $s$ into generalized shift components $s^\lambda$ for the distinct roots of $C$. Then
\[
c(x)-c(x)^2=\sum_{\lambda,\mu\ne1,\ \lambda\mu=1}s^\lambda_0 s^\mu_0 .
\]
Sum ordered pairs, including equal roots. The map $c$ takes values of weight one, satisfies $c(x^2)=c(x)$, and fixes idempotents. Without reciprocal pairs it produces an idempotent for every input.

## Why it works

**CHECKED** The polynomial projector kills every other generalized component and fixes constants. A nonzero-base component is $\lambda^n$ times a vector polynomial in $n$. Products multiply the bases. A zero-base component has finite support, so its products also have no base-one component. Project $Es=s^2$ onto the whole generalized base-one space of the enlarged recurrence for the products. The reciprocal sum is constant even if its individual terms are polynomial in $n$. Evaluate at zero.

## Limits

A repeated root at one invalidates the constant projection. Reciprocal pairs can cancel. I did not check the full classification of train roots.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — For a hypothetical finite reconstruction of a normalized blocking map, test the common recurrence first. Repeated squaring of a scalar $0<t<1$ gives $t^{2^n}$, which has no nonzero constant-coefficient recurrence by division by the slowest-decaying term. This simple spectral model fails the premise.
