---
name: An endpoint identity for paired divided differences
does: Collapse a weighted square integral of a divided difference to two endpoint values.
use_when: Resolvent products on a symmetric interval produce a factor of one minus the product of the parameters.
kind: algebraic
field: Operator theory
status: proved
checked: CHECKED by Codex · verified the Jacobian, normalization and scalar resolvent test
source: https://hexagonmath.org/2612.09598v1 · §5, identity for divided differences and its two applications, definitions in §4
found: 2026-12-29
---

## Statement

PROVED. For smooth \(\varphi:[-1,1]\to\mathbb R\), also entrywise for matrices,
\[
 \int_{-1}^1\!\int_{-1}^1\frac{\varphi(s)-\varphi(v)}{(s-v)(1-sv)}
 \frac{ds\,dv}{\pi^2}=\frac{\varphi(1)-\varphi(-1)}4.
\]
In particular for real symmetric \(T\) with spectrum strictly inside \((-1,1)\), \(R_s=(I-2sT+s^2 I)^{-1}\), one has \((\int R_s ds/\pi)^2=(I-T^2)^{-1}/4\) over this interval.

## Why it works

CHECKED. Put \(v=\tanh y,\ s=\tanh(y+z)\). The weight including Jacobian becomes \(1/(\pi^2\sinh z\cosh z)\). Integrate the translated difference first in \(y\) on growing symmetric intervals. Only \(z(\varphi(1)-\varphi(-1))\) survives. For \(\varphi(s)=s/(1+s^2)\) the integral separates into two copies of \(1/2\) and the endpoint difference is 1. With \(sR_s\), multiplying the numerator by both inverse denominators gives \((s-v)(1-sv)I\).

## Limits

A bounded divided difference suffices for the corner integrability since \(1/(1-sv)\) is integrable. The resolvent application needs common functional calculus. I did not audit the nonlinear matrix path that uses it.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED · Untested. On the centered normalized transfer operator, endpoint resolvents already blow up as an eigenvalue tends to one. Kill any direct gap argument that assumes an endpoint norm or an integrable majorant uniform to that edge.
