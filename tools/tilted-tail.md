---
name: Eliminating periodic tails by an exponential tilt
does: Forces a decreasing service law to be memoryless from an affine translated log average and a convolution identity.
use_when: Differencing a constant tail average leaves an unknown arithmetic period.
kind: rigidity
field: Probability and information theory
status: proved
checked: CHECKED by Codex for boundedness, the martingale period argument and the transform obstruction.
source: https://hexagonmath.org/2612.07639v1 §9, Proposition 9.1, pp. 12–13
found: 2026-12-28
---

## Statement

**PROVED** (continuous part of the last step). Let \(f>0\) be a nonincreasing right-continuous probability density on \((0,\infty)\) with finite mean and finite real entropy \(H\). Assume for every \(w\ge0\),
\[
\int_0^\infty -f(s)\log f(w+s)\,ds=H+\kappa w
\]
with finite \(\kappa\). Suppose \(q(x)=c e^{\gamma x} f(x)\), \(c,\gamma>0\), is a probability density and \(q=P*f\) for a probability \(P\) on the half-line. Then \(f\) is exponential.

## Why it works

**CHECKED.** From \(\log u\ge1-1/u\) get \(\kappa w\ge\int_0^w f\), so \(f(0+)\le\kappa\). Set \(h(w)=-\log f(w)-\kappa w\). Then \(h\le H\) by monotonicity and its forward \(f\)-average is constant. To bound below for \(w\ge1\), evaluate that average at \(w-1\). On \(s\le1\), the integrand \(h(w-1+s)\le h(w)+\kappa\), and elsewhere it is at most \(H\). This gives a uniform lower bound. Extend at zero by right continuity.

Layer integration against \(-df\) and right differentiation make \(h\) harmonic for positive increments with law \(-df/f(0+)\). Along their partial sums \(S_n\) the bounded martingale \(h(w+S_n)\) has increments vanishing in mean square. Conditional Jensen given the last increment bounds \(E|h(w+S_1)-h(w)|^2\) by every successive mean-square increment. Hence almost every increment is a period, first on rational \(w\), then everywhere. Positive differences of periods are periods even on the half-line.

A dense period group makes \(h\) constant. If instead the group is \(d\mathbb Z\), the measure \(-df\) is supported on multiples of \(d\), so \(f\) is constant on successive length-\(d\) blocks with geometric block ratio. Its transform at \(2\pi/d\) vanishes. The tilted block integral is nonzero there and the convergent block sum cannot cancel. This contradicts convolution.

## Limits

**CHECKED.** Without the convolution assumption geometric steps can satisfy the affine average. This entry assumes the monotonicity and equality conditions that the queue argument works to obtain.

## Tried on

- **Yang–Mills (2026-12-28), ARGUED.** No direct use. Discrete scaling might leave periodic corrections, but there is no known positive scalar convolution identity for the Wilson pressure at a shifted coupling.
