---
name: Two translated clouds for sharp location coverage
does: Compute the best bounded translation-equivariant coverage from the response to Bernoulli contamination.
use_when: Sample size is fixed and an arbitrary bounded-support distribution can have a distant second cluster.
kind: bound
field: Nonparametric inference
status: proved
checked: Codex checked the stochastic sandwich, convex maximum and two translated failures
source: https://arxiv.org/pdf/2612.40279v1 §2 Proposition 1 and Theorem 1 pp. 3–6
found: 2026-12-26
---

## Statement

PROVED · Let \(T\) be a real parameter on **all** bounded-support real laws. Assume monotonicity for stochastic order, \(T(aX+b)=aT(X)+b\) for \(a>0\), and \(T(-X)=-T(X)\). Put
\(\epsilon=\inf\{\lambda:T(\mathrm{Bernoulli}(\lambda))>0\}\),
\(b_n=(1-\epsilon)^n+\epsilon^n\). For \(n\ge1\) i.i.d. observations the sample range covers with probability at least \(1-b_n\) uniformly. A measurable translation-equivariant region, possibly independently randomized, valid at level \(1-\alpha\) for all these laws, must under **any** real sampling distribution be unbounded with probability at least \(1-\alpha/b_n\), unbounded both ways with probability at least \(1-2\alpha/b_n\). In particular bounded equivariant coverage is sharp.

## Why it works

CHECKED · A Bernoulli upper sandwich at every point below \(T\), and reflection, give mass at least \(\epsilon\) on each closed side. For the strict tails \(p,q\), maximize \(p^n+q^n\) over \(p+q\le1,\ p,q\le1-\epsilon\). The maximum is \(b_n\).

Take bounded \(X\) and independent \(J\) Bernoulli with \(\epsilon<\lambda\le1/2\), using \(1/2\) at the endpoint. Then \(T(X+KJ)=K T(J)+O(1)\) lies arbitrarily far from both clouds. All labels zero and all labels one have probabilities \((1-\lambda)^n,\lambda^n\). Equivariance turns these into failures for finite upper and lower endpoints respectively. Replacing \(K\) by \(-K\) interchanges the costs. Let \(K\) grow, then \(\lambda\downarrow\epsilon\). The sum of the two probabilities of finite endpoints is at most \(2\alpha/b_n\). Intersect or union those events. Truncated product laws converge in total variation for the last extension.

## Limits

The full class and equivariance are essential. With a known support bound even the whole support is available as an interval. No guarantee for dependent observations or a restricted model follows from this obstruction.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · No direct use. A log partition ratio is not automatically such a location functional and Monte Carlo chains are dependent. The separate coverage-envelope entry is the closer test.
