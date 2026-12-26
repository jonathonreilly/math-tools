---
name: Convex transport of a Bellman interchange inequality
does: Propagate an optimal ordering inequality through any increasing convex cost transformation.
use_when: An exchange advantage depends on a nested expectation and a minimizing pair may escape to infinity.
kind: comparison
field: Probability and optimal stopping
status: proved
checked: CHECKED by hand the stationary signed measure, escape case and direction of the contact argument. No endpoint box replay.
source: https://hexagonmath.org/2612.08125v1 §§2–4, convex transformation theorem and §6 on endpoint verification
found: 2026-12-26
---

## Statement

PROVED. For an atomless integrable real cost \(Z\), put \(\psi(x)=\mathbb E(x-Z)_+\) and
\[
 D(x,y)=\psi(y-\psi(x))+\psi(x)-\psi(x-\psi(y))-\psi(y).
\]
If \(D\ge0\) for every \(x\le y\), the same holds for \(h(Z)\) for any finite convex nondecreasing \(h:\mathbb R\to\mathbb R\), even with infinite positive mean. Equivalently for i.i.d. costs, descending values maximize the composition of \(q\mapsto q+\psi(v-q)\) for every finite list and terminal \(q\).

## Why it works

CHECKED. Start with slope bound \(L\) and \(U=(1-t)Z+t h(Z),\ t<1\). The velocity is convex in \(U\) since its secant slope is \((r-1)/(1-t+tr)\) for a secant slope \(r\) of \(h\). Write \(F,\psi,D\) for this law. At a negative minimizing pair let \(a=x-\psi(y), b=y-\psi(x), A=F(a), B=F(b)\). For \(I_s=1_{U<s}\),
\[
 J= I_b+(1-B)I_x-I_a-(1-A)I_y .
\]
Stationarity gives \(A=F(x)(1-B), B=F(y)(1-A)\). Hence \(EJ=0,\ E[UJ]=-D\). The kernel is nonnegative between \(a,b\) and nonpositive outside. Replacing the velocity by its secant increases its pairing with \(J\), so \(\partial_t D=-E[(h(Z)-Z)J]\ge C D\) there with \(C=\max(0,L-1)\).

For \(m=EU,\ d=y-x\), \(D\ge-\psi(\min(x,m-d))\). The only negative escape is \(x\to+\infty\) at bounded spacing, with limiting gap \(\psi(m+d)-\psi(m-d)-d\). Its stationary kernel is \(I_{m+d}-I_{m-d}-(F(m+d)-F(m-d))\), with identical sign and moments. At a negative minimum of the discounted infimum plus \(\epsilon t\), the attaining branch touches from above and would have positive derivative despite a left minimum. Finally extend \(h\) linearly above increasing cutoffs and use a common affine lower bound for domination.

## Limits

Atomlessness permits differentiating before the endpoint. The condition on the entire initial gap is essential. The paper reduces a family of Weibull laws to one shape this way, then uses separate rational inequalities and box checks.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. For a proposed interpolation first push its signed derivative onto one plaquette variable and count sign changes. Reject the secant proof if there are more than two or no stationary first-moment identity. Open. The comparison alone has no group dependence.
