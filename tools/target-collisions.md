---
name: Counting exceptional targets by their mutual congruences
does: Upgrade a mean square over all residue classes to an exceptional-set bound for one moving residue per modulus.
use_when: The source is fixed while the targets are sparse and the moduli exceed the level of distribution.
kind: counting
field: Analytic number theory
status: proved
checked: CHECKED by hand the diagonal absorption, exponents and conductor expansion. The analytic input and numerical sieve certificates were not replayed.
source: https://github.com/lfalive/math-papers/blob/25dc1ff66065e4825174b8f8cdf7b82e1fd06e08/paper/class-two-sums/paper.pdf §9 (16)–(17), §10.1, pp. 41–44
found: 2026-12-28
---

## Statement

PROVED (abstracted from §9). On a finite set of $K$ distinct exceptional targets let $\pi_f$ be residue maps for $M$ indices. Take $T>0$, $B,V\ge0$. Suppose two distinct targets coincide in at most $B$ maps, $\sum_{f,x}|b_f(x)|^2\le V$, and $\sum_{z,f}|b_f(\pi_f z)|\ge KT$. If $T^2>BV$, then
$K\le MV/(T^2-BV)$.

In the paper the indices are odd squarefree conductor ideals with norms in a dyadic block of size $F$ in $\mathbb Z[\sqrt{-5}]$. On $|z|\le\sqrt X/\log^3 X$, use $M\ll F$, $B\ll_\epsilon X^\epsilon$ by counting divisors of the difference. With $L=\log X$, $X^{.49}\ll F\le X^\alpha$, $V\ll X(X+F^2)/F$, $T\gg X/L^5$, one gets $K\ll L^{10}(1+X^{2\alpha-1})$ for fixed $.49<\alpha<1$ and sufficiently small $\epsilon$.

## Why it works

CHECKED. The squared norm of the incidence counts is at most $MK+BK(K-1)$. Pair with $|b|$ and absorb. Here $BV/T^2\ll X^\epsilon L^{10}(1/F+F/X)$. The large sieve is CITED. For a source coprime to the moduli, separate characters of exact conductor $f$ in the residue error $R_D$, giving $R_D(z)=\sum_{f\mid D}b_f(z)/\varphi(D/f)$ on units. Remove small conductors first, then pigeonhole one dyadic block for the total over the exceptional set. For product sources subtract the noncoprime contribution before inversion (§10.1).

## Limits

ARGUED. A single stubborn target can be exceptional at every scale. The bound requires common source data. The exponent 83/250 uses α = 333/500 and a separate two-way sieve.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No direct use. Distinct cutoffs change the source, and the prescribed coupling could always be exceptional.
- Erdős–Turán type additive representation questions (2026-12-28) · ARGUED. Useful only for an exceptional-set version with residue errors. A thin exceptional set does not establish a pointwise bound.
