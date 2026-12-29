---
name: Comparing sector coefficients under exchange of torus cycles
does: Remove derivative terms and fix relative normalization by comparing the same insertion in two quantization directions.
use_when: A chosen cut permits arbitrary winding-dependent coefficients and a transverse cut gives a second expansion.
kind: rigidity
field: Torus field theory
status: proved
checked: CHECKED coefficient comparison and a missing-sector failure (assistant)
source: https://hexagonmath.org/pdf/2612.07482v1 Proposition 7.5, (7.14)–(7.15), pp. 60–61
found: 2026-12-26
---

## Statement

PROVED in the paper, here in reduced algebraic form. Suppose for all independent real $\alpha,\beta$ and complex $z$ two absolutely convergent Fourier series agree. At frequency $(k,m)\in\mathbb Z^2$ their coefficients are
$$p_{km}\{a_k+b_k(z-u_m)+c_k(\bar z+u_m)\},\qquad
p_{km}D\{a'_m+b'_m(i\tau z+v_k)+c'_m(-i\tau\bar z-v_k)\}.$$
Take all $p_{km}\ne0$, $\tau>0$, $D\ne0$, fixed scalars $u_m,v_k$, and $b,c$ odd in $k$. Then all $b,c,b',c'$ vanish and $a_k=Da'_m$ is independent of both indices.

## Why it works

CHECKED. Fourier uniqueness and varying real and imaginary parts of $z$ give $b_k=i\tau D b'_m$ and $c_k=-i\tau D c'_m$ for every pair. Each is constant and oddness kills it. Compare constant terms. The paper varies a smooth source of fixed integral to prescribe its two first moments and the complex derivative of a Green function independently. The latter cannot reduce to an affine functional because its analytic kernel has a pole. Rotation swaps the periods. For unit charge $D=\tau^K$.

## Limits

The support graph of the weights matters. With only $k=m$ and $u_m=v_k=0$ a nonconstant odd $b_k$ can survive by defining $b'_k=b_k/(i\tau D)$. I did not verify classification of the insertion before comparison.

## Tried on

- Yang–Mills mass gap (2026-12-26) · ARGUED · Untested. Compare electric and magnetic twist expansions on one Wilson rectangle. Check first that the sector support is connected and that source parameters vary independently. A conserved diagonal label defeats this comparison. Even complete coefficient matching supplies no magnitude estimate.
