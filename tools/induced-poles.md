---
name: Subtract induced poles before reading an energy shift
does: Remove the first variation of an already promoted propagator and extract the remaining displacement and residue.
use_when: Logarithmic insertions generate higher poles while the leading denominator itself has become an operator.
kind: algebraic
field: String field theory
status: conditional
checked: Codex checked the Duhamel polynomial and all Laurent coefficients. Worldsheet tables and the AdS lift were not verified.
source: https://arxiv.org/pdf/2612.35648v1 §5.2.1 (5.23)–(5.44), Appendix I.3.5
found: 2026-12-26
---

## Statement

PROVED formal coefficient rule. Put $d=n-a$ and $J[f]=\int_T^\infty e^{-d\ell}f(\ell)\,d\ell$ for finite $T\ge0$ and $\Re d>0$, continued meromorphically. Suppose the leading propagator with numerator $p(b)$ has already replaced multiplication by $a$ by $a+\epsilon L$ in the exponential, where
$$L=-a^2\partial_{aa}/2+a^2\partial_{ab}/2+b(a+b)\partial_{bb}/2-2a\partial_a+2(a+b)\partial_b.$$
With analytic coefficients near the pole, subtract from the original first-order polynomial in $\ell$ the term
$$g=-a^2p\ell^3/6+(-ap+a^2p'/4)\ell^2+[2(a+b)p'+b(a+b)p''/2]\ell.$$
Write the remainder as $\sum_{k=0}^3 f_k(a,b)\ell^k$. At $a=n$ require $f_3=0$ and $2f_2-6\partial_a f_3=0$. Then its integrated principal part is $q/d^2+r/d$ with
$$q=f_1-2\partial_a f_2+3\partial_a^2 f_3,\qquad r=f_0-\partial_a f_1+\partial_a^2f_2-\partial_a^3 f_3$$
evaluated there. If a single moving simple pole has nonzero leading residue $p$ in the $1/d$ convention, its displacement in $a$ is $-\epsilon q/p$ to first order.

## Why it works

CHECKED. Integrating $e^{-sa}L(e^{sa}p)$ from $s=0$ to $\ell$ gives $g$ by direct differentiation. The finite interval $[0,T]$ contributes an entire Laplace factor. Expand $k! f_k(n-d,b)/d^{k+1}$ for each $k$ and compare with $(p+\epsilon r)/(d+\epsilon\gamma)$. The fourth and third poles provide consistency tests before any fit.

## Limits

ARGUED. The paper uses this formally in the curvature expansion. A degenerate level gives a weighted sum of shifts. Vanishing leading residue, other singular sources, or nonanalytic remainders invalidate single-state recovery. No remainder bound follows from this algebra.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no direct gap use. A test on two states with opposite shifts and equal residues makes the double pole vanish despite splitting. An isolated pole and a uniform expansion near it would already require additional spectral control.
