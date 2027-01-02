---
name: Clearing denominators in a CM division sum
does: Turn a uniform small-value enclosure for an elliptic zeta sum into an exact vanishing certificate.
use_when: A central value is a character sum at torsion points and all conjugates differ only by phase or conjugation.
kind: computation-to-proof
field: Complex multiplication
status: proved
checked: CHECKED by hand the telescoping, valuation inequality and conjugate norm test. No numerical enclosures replayed.
source: https://hexagonmath.org/2612.09470v1 §2 p. 2 and §§3–4
found: 2026-12-29
---

## Statement

PROVED in the paper's setting. On \(y^2=x^3-1\), uniformized by \((\wp,\wp'/2)\) for \(\Lambda=\Omega\mathbb Z[e^{i\pi/3}]\), let \(Z(z)=\zeta_\Lambda(z)-\pi\bar z/\mathrm{area}(\Lambda)\). For a point \(P\) of exact order \(n\ge3\), \(n^2 Z(P)\) is an algebraic integer. Thus for a finite sum \(S=\sum c_P Z(P)\) of such points of common order, with algebraic integer coefficients, if all embeddings of \(n^2 S\) have modulus below one then \(S=0\). In §2, \(S=6 f L(\rho,1)/\Omega\), with \(f\) a conductor generator. The paper checks the equal-modulus condition by the unit action on the indexing residues.

## Why it works

CHECKED. For \(1\le k\le n-2\), the zeta addition formula gives the slope \(s_k=Z((k+1)P)-Z(kP)-Z(P)\), using the tangent first. Oddness and periodicity give \(\sum s_k=-nZ(P)\). At any finite place with \(v(x)<0\), the formal parameter \(-x/y\) has valuation \(-v(x)/2\). Above \(v(n)\), the linear term in multiplication by \(n\) would strictly dominate all higher terms, impossible for nonzero torsion. Hence the three intersection abscissae all have valuation at least \(-2v(n)\). Their sum is \(s_k^2\), so \(ns_k\) is integral. A nonzero algebraic integer has absolute norm at least one.

## Limits

Requires the stated integral model and differential. A small value in one embedding alone is insufficient. The derivative has no supplied integrality certificate. The CM identification and ball arithmetic are taken from the paper.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, no direct use. There is no comparable integral normalization or conjugate control for the Wilson defect.
- Birch–Swinnerton-Dyer conjecture (2026-12-29) — ARGUED, useful for certifying the first vanishing in explicit CM cases. Higher vanishing remains open here.
