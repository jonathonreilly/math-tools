---
name: Endpoint test for inflections of a Lebesgue function
does: Count all inflections inside one interpolation interval with two endpoint signs.
use_when: A sum of absolute Lagrange polynomials is hard to control between adjacent nodes.
kind: counting
field: Approximation theory
status: proved
checked: Codex checked the root count and outermost intervals by interlacing
source: https://arxiv.org/pdf/2612.40222v1 Lemma 2.1 pp. 3–4 and §3
found: 2026-12-26
---

## Statement

PROVED · For \(n\ge3\) distinct real nodes and adjacent \(a<b\), let \(\ell_i\) be the fundamental polynomials. Choose \(s_i=\operatorname{sign}\ell_i((a+b)/2)\) and \(p=\sum s_i\ell_i\). Then \(\sum|\ell_i|=p\) on \([a,b]\). The number of interior sign-changing zeros of \(p''\) is
\[
\mathbf 1_{p''(a)>0}+\mathbf 1_{p''(b)>0}.
\]
Both derivatives are of this same polynomial. Thus concavity is certified by nonpositivity at both ends.

## Why it works

The nodal values of \(p\) alternate except for the pair \(1,1\). At least one fundamental polynomial is negative inside the gap, so \(p>1\) there. Every other gap contains an odd number of roots counted with multiplicities. With degree at most \(n-1\) this forces exactly one simple root per other gap, and at most one additional root, real and exterior. CHECKED · The interior maximum furnishes a derivative root. All derivative roots interlace simple roots, so even at an outermost interval that maximum lies between two roots of \(p\). It is unique and has negative curvature. On each side there can be at most one zero of \(p''\), simple, including the corresponding endpoint. This explains the strict signs.

## Limits

Do not use derivatives from the neighboring pieces. Weighted absolute sums may destroy the repeated pair and the interior maximum. I did not replay the finite threshold search or verify the asymptotic error estimates.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · No direct use. Even a fully certified interpolation norm would still need a cutoff-independent approximation error for the pressure difference.
