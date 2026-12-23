---
name: Product separation by Frobenius powers
does: Write a two-vector product as a sum of functions of one mixed vector.
use_when: One vector is idempotent and the algebra has characteristic two.
kind: algebraic
field: Algebraic complexity
status: proved
checked: Codex by hand, checked the exponent range and zero-frequency term
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000161-shallow-functions-sums-of-products/tex/blocks-proof.tex#L106-L113 (Loading two vectors, also layers.tex lines 46–48)
found: 2026-12-22
---

## Statement

PROVED. Work in a commutative algebra over a finite field $K$ of characteristic two. Let $v,w$ have length $V\ge1$, $w_i^2=w_i$, $Q=2^a$ for integer $a\ge0$, and $QV<|K|-1$. If $\deg f<Q$ and $g$ is multilinear, then with coordinatewise powers and $z_\mu=v+\mu w$,
$$f(v)g(w)=\sum_{\mu\in K^\times} f(z_\mu)\,g(\mu^{-Q}z_\mu^Q).$$
An arbitrary polynomial in the idempotents may first be reduced to multilinear form.

## Why it works

CHECKED. The second argument equals $w+\mu^{-Q}v^Q$. All exponents are $j-Qk$, $0\le j<Q$, $0\le k\le V$. Only $j=k=0$ gives zero and no other multiple of the multiplicative group order occurs. Summing over the group selects the constant with coefficient one.

## Limits

The right side costs $|K|-1$ terms and degree up to $QV+Q-1$. If $j=Q$ is allowed a spurious constant can survive. I did not check the subsequent degree reduction.

## Tried on

- Yang–Mills (2026-12-22) — No direct use. Real Wilson factors do not admit additive Frobenius. The method can merge binary indicator data but loses their real multiplicities.
