---
name: Multiplicative twist preserving a finite head
does: Forces vertical translates with zeros close to the abscissa of absolute convergence.
use_when: Frequencies are logarithms of products of two shifted integers and a long initial segment must retain its sign.
kind: construction
field: Dirichlet series
status: proved
checked: CHECKED by Codex, character mean and passage to a translated zero by hand
source: https://arxiv.org/pdf/2612.33189v1#page=50 (Proposition 20.1, pp. 50–51, also https://arxiv.org/pdf/2612.33218v1#page=19 Theorem 9.1)
found: 2026-12-22
---

## Statement

PROVED in both spectral families. CHECKED common argument. Let $b$ be a positive integer, $d$ real, $a_k>0$, $a_k=Ck^{d-1}+O(k^{d-2})$, $C>0$. For every $\epsilon>0$, $\sum_{k\ge1}a_k[k(k+b)]^{-s/2}$ has infinitely many nonreal zeros with $d<\Re s<d+\epsilon$.

## Why it works

Make the first $K$ terms outweigh the tail at $d+\epsilon$. Choose prime $p>K+b$ congruent to one modulo $8(K+b)!$. Put $f(m)=\chi_p(m/p^{v_p(m)})$ for the quadratic character. CITED Dirichlet and reciprocity give existence and $f=1$ through $K+b$. Twist by $f(k)f(k+b)$. Its mean is $-1/p$. Indeed $f$ has mean zero by splitting into fixed valuations and discarding the vanishing tail. Thus the two exceptional classes contribute zero. Counting $y^2=x(x+b)$ by $(2x+b-2y)(2x+b+2y)=b^2$ gives $p-1$ pairs, establishing the mean.

CHECKED. Partial summation gives the twisted sum at $d+h$ times $h$ tending to $-C/p$ as $h\downarrow0$, so it has a real zero inside. CITED Kronecker approximation on finitely many prime logs, then absolute tail control, gives locally uniform convergence of unbounded vertical translates to the twist. Apply Rouché on a small circle around that zero and choose disjoint translates.

## Limits

No useful height bound. Arbitrary independently chosen spectral phases need not arise by translation. I did not check all projective multiplicity formulas.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. The multiplicative frequency structure is missing from Wilson spectra, and complex zeros alone cannot bound a real pressure.
