---
name: Compressing a modulus while preserving bounded order tests
does: Replaces an arbitrary cyclic modulus by one of polynomial size in fixed dimension without losing threshold comparisons.
use_when: Many bounded integer linear forms on one vector are tested for small additive order.
kind: algebraic
field: Diophantine geometry
status: proved
checked: CHECKED by Codex — verified the invariant, growth bound and digit argument for all test rows.
source: https://hexagonmath.org/2612.09620v1 §5, integral alternative to changing the modulus
found: 2026-12-28
---

## Statement

PROVED for equations and order lower bounds, CHECKED simultaneous version. Let $u\in\mathbb Z^\ell$, modulus $q\ge1$, $B\ge1$ integer. For any integer row $a$ with $|a_i|\le B$ let $o_q(au)=q/\gcd(q,au)$. There are $v\in\mathbb Z^\ell$ and $N\ge1$ with
$$\min(B+1,o_q(au))=\min(B+1,o_N(av))$$
for all such rows. Put $M_0=(1+2\ell B^2)^{3^\ell}$, $U=\ell B^2 M_0$. One may take $N\le M_0(2+B^2\ell U(U+1)^\ell)$.

## Why it works

Use as equation rows all $ta$ with $1\le t\le B$ satisfying $q\mid t(a u)$. These rows have height at most $B^2$. Maintain $du=qy+Ru$ starting with $(1,0,I)$. For equation row $b$ with $bu=qz$ and $h=bR_j\ne0$ update
$$d'=hd,\quad y'=hy+(dz-by)R_j,\quad R'_k=hR_k-(bR_k)R_j.$$
CHECKED. Since $bRu=q(dz-by)$ this preserves the identity, zeros column $j$, and keeps all previously killed rows zero. The entry bound cubes at most $\ell$ times. At termination $aR=0$ preserves the exact order via $av/N=\pm au/q$ for $v=Dy+Rw$, $D=2+B^2\ell U(U+1)^\ell$, $N=D|d|$, $w_i=(U+1)^{i-1}$. Otherwise $aRw$ is nonzero by successive reduction modulo $U+1$, and $0<|t aRw|<D$ for $1\le t\le B$. Thus the new order exceeds $B$.

## Limits

To avoid enumerating tests one needs a separate way to find violating rows. The polynomial exponent depends strongly on dimension. Only truncated orders are preserved in general. No height conjecture is used.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No direct use. Continuous group labels are outside the cyclic finite-test setting.
