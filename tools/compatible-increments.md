---
name: Sharp recovery from compatible increments
does: Bounds the enclosing radius of third derivatives using pairwise increment errors and individual fourth derivative caps.
use_when: A vector-valued inverse problem gives differences of histories with an unknown shared trend.
kind: bound
field: Optimal recovery and mathematical relativity
status: proved
checked: Codex — checked placement of the Jung factor, optimization and the equality spline
source: https://hexagonmath.org/2612.08324v1 §1, compatible-increment theorem and odd differentiation rule
found: 2026-12-26
---

## Statement

PROVED. For finitely many \(\Psi_i\in W^{4,\infty}_{\rm loc}(\mathbb R;\mathbb R^d)\), \(d\ge1\), suppose \(\|\Psi_i^{(4)}\|_\infty\le D\) individually in Euclidean norm and \(|(\Psi_i-\Psi_j)(b)-(\Psi_i-\Psi_j)(a)|\le\sigma\) for all \(a,b,i,j\). For \(D,\sigma>0\), \(J=\sqrt{2d/(d+1)}\), the minimum enclosing radius of \(\Psi_i'''(0)\) is bounded for every \(h>0\) by
\[
 \tfrac3{10}\sigma J h^{-3}+\tfrac34 Dh.
\]
The optimized bound \((6\sigma J/5)^{1/4}D^{3/4}\) is sharp.

## Why it works

PROVED. Subtract one history and constants to get bounded differences. At unit scale use odd knots \(2j+1\), \(r=-11+2\sqrt{30}\), weights \(\omega_0=-3(3-r)/(21+r)\), \(\omega_j=3(1-r)^2r^{j-1}/(21+r)\) for \(j\ge1\), \(\omega_{-j-1}=-\omega_j\). The third derivative is the weighted sample sum plus an integral against the fourth derivative. The odd cubic remainder kernel has \(L^1\) norm \(3/4\). The positive-side absolute weights sum to \(3/5\).

CHECKED. Pair opposite knots. Only the sampled parts need a common centre by Jung’s inequality, costing \(J/2\) times their diameter. Each individual bias fits a ball of radius \(3Dh/4\) after translating out the shared bias. Optimize at \(h^4=6\sigma J/(5D)\). For \(D=1\), extend \(q(t)=t^3/6-t^4/24-t/3\) on \([0,2]\) by \(q(t+2)=-q(t)\). It has half-range \(5/24\), fourth derivative of modulus one a.e. and third derivative one at zero. Use \(h^4q(t/h)\) times regular simplex unit vectors of mutual distance \(2/J\). The increment cost is exactly \(\sigma\).

## Limits

All real increments are required. A pairwise fourth derivative bound loses the separate bias control. I did not check every kernel knot or the transfer to actual null receptions.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, untested. To recover a third source derivative of a finite-size difference, first test the individual fourth cumulant cap in physical units. Bulk growth or a shrinking admissible source interval rules out the estimate as stated.
