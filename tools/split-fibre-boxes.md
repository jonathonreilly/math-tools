---
name: Balanced factor boxes on a split fibre
does: Construct many distinct primitive pairs by making a common height divisor recoverable from two factorizations.
use_when: Two bilinear forms split at a special parameter and a polynomial exceptional set must be avoided.
kind: counting
field: Rational points of bounded height
status: proved
checked: CHECKED the factorizations, injectivity, parameter count and coprimality loss (assistant)
source: https://hexagonmath.org/pdf/2612.07416v1 §4.1, (27)–(30), Proposition 4.1, pp. 13–15
found: 2026-12-26
---

## Statement

PROVED in the paper's split-fibre construction. Fix an integer $a\ge1$, $M$ a multiple of $2a$ and every integer from 2 through 103. Write $e_+,e_-,r_+,r_-,t_+,t_-$ for $1+Mw_i$ in that order with positive integer $w_i$. Define $x_0\pm ax_1=e_\pm r_\pm$, $y_0\pm ay_1=e_\pm t_\pm$. Put $F=x_0y_1-x_1y_0$, $G=x_0y_0-a^2x_1y_1$. For any fixed nonzero rational polynomial $Q(w)$ there are $\gg_{a,M,Q}B(\log B)^3$ distinct primitive pairs $(x,y)$ arising with $Q(w)\ne0,\ F>0$ and
$$a^2\|x\|_\infty\|y\|_\infty\max(a^2|F|,|G|)/\gcd(F,G)\le B$$
for all sufficiently large $B$.

## Why it works

CHECKED. $2aF=e_+e_-(r_-t_+-r_+t_-)$ and $2G=e_+e_-(r_+t_-+r_-t_+)$. Congruences give integral quotients after dividing by $e_+e_-$. Enforce coprimality of opposite products for each coordinate pair and $\gcd(r_\pm,t_\pm)=1$. These nine pair tests give primitivity and recover $e_\pm$ as the common divisor of corresponding linear forms.

Take $w_i$ in $[2^{d_i},2^{d_i+1})$ with
$$d=(2v,2u,2(u-v)+w+3,w,2(u-v)+k+6,k),\quad k=n-3u+v-w.$$
Take a sufficiently large fixed lower cutoff on $v,w$, with $v\le u\le n/6,\ w\le n/6$. The offsets force $F>0$. Substitution bounds the height by $C_{a,M}2^{2n}$ and $\sum d_i=2n+9$. Choose maximal such $n$ with this upper bound at most $B$. There are order $n^3$ disjoint boxes. For each coprimality test, primes up to the shorter side length $L$ cost at most $\sum_{p>103}4/p^2\le4/103$. Above $L\ge200M$ at most one prime divides each shorter-side value and its proportion on the other side is at most $1/L+1/L$. Increasing the cutoff leaves a positive fraction even after nine tests and the polynomial zero bound $\sum_i\deg_i(Q)/2^{d_i}$.

## Limits

A nonzero equation on the ambient space can vanish identically on the chosen fibre. Check its pullback first. The paper gives outlines for several steps. I did not replay its Lean project or the complementary thin-set asymptotic.

## Tried on

- Yang–Mills mass gap (2026-12-26) · ARGUED · No direct use seen. Untested.
- Manin’s conjecture with exceptional thin sets (2026-12-26) · ARGUED · Test another split conic bundle by comparing height and box-volume exponents after gcd cancellation. A deficit in free scale parameters kills leading-order excess. Open.
