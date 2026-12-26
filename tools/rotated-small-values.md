---
name: One small-value set controls every power of a root multiset
does: Convert pointwise anti-concentration into simultaneous lower bounds for coefficient heights after powering.
use_when: Products of rotated values are strongly dependent but a small exceptional arc set would suffice.
kind: concentration
field: Random polynomials
status: proved
checked: CHECKED the Hamming distance scale, rotation union and Parseval conversion by hand. No audit of the arithmetic rigidity inputs.
source: https://hexagonmath.org/2612.08106v1 §4, Heights of powers
found: 2026-12-26
---

## Statement

PROVED. Take a monic degree-\(n\) polynomial \(P\) with fixed integer constant \(0<|a_0|\le H\) and independent interior integer coefficients in \([-H,H]\) with maximum atom \(\le1-\tau\), \(H\ge1,\ \tau>0\) fixed. Put \(P_{[m]}(x)=\prod_{\alpha:P(\alpha)=0}(x-\alpha^m)\) counting multiplicities. For \(2\le L\le C\log^4 n\), fixed \(C\), with failure probability \(O(\exp(-cn/L^6))\),
\[
 \max_j |[x^j]P_{[m]}|\ge (b\sqrt n/L)^m/\sqrt{2(n+1)}
 \quad(2\le m\le L)
\]
for positive \(b,c\) depending on \(H,\tau\) and large enough \(n\).

## Why it works

PROVED. At fixed unit \(z\), project onto whichever real or imaginary axis has at least half the powers of size at least \(1/\sqrt2\). Extract independent fair two-point components from those coefficient laws. A narrow interval gives an antichain of bit subsets after orienting every bit, so \(\Pr(|P(z)|\le2T)=O(T/\sqrt n)\) for \(T\ge1\).

CHECKED. Take \(T=b\sqrt n/L\) and \(F=\|(1-|P|/(2T))_+\|_2\) on normalized arc length. For small \(b\), \(F\le1/(8\sqrt L)\) with probability at least half. Parseval makes its change at Hamming distance \(d\) at most \(H\sqrt d/T\). Doubling that threshold needs distance \(\gtrsim n/L^3\). Distance to the good set has bounded differences and median zero, yielding the exponent. Thus the arc fraction below \(T\) is at most \(4F^2\le1/(4L)\). For each \(m\), outside a union of \(m\) rotations, \(|P_{[m]}(z^m)|=\prod_{\zeta^m=1}|P(\zeta z)|>T^m\). Parseval again bounds a coefficient.

## Limits

Use a separate \(L=2\) run for the strongest square bound. The retained arcs can depend on \(m\). The field conclusion additionally needs CITED low-height dependence, height lower bounds and estimates on modular roots.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. A possible check on angular cancellations, but the independent coefficient premise fails for trace coefficients coupled by the same gauge field. No direct use seen.
- Lehmer’s problem · ARGUED. The exceptional-set estimate by itself gives no bound on the integral of the unbounded negative logarithm. Test control very near zeros first.
