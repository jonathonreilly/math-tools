---
name: Quadratic obstruction from a quantized determinant tangent
does: Force a subsequence lower bound for rational targets on a determinant-one surface.
use_when: An arithmetic grid misses the tangent functional even when individual entries can be rounded more accurately.
kind: bound
field: Diophantine approximation
status: proved
checked: CHECKED by Codex by expanding the determinant and reversing the Smith multiplicities.
source: https://arxiv.org/pdf/2612.36054v1 §3.1 and §6.3, Theorem 9, pp. 14 and 25
found: 2026-12-26
---

## Statement

PROVED. Fix $t\ge2$, $1\le r<t$, $k=t-r$, $U\in SL_t(\mathbb Q)$. For infinitely many positive integers $\nu$, every integral $B$ with determinant $\nu^k$ and Smith diagonal $(I_r,\nu I_k)$ satisfies
$$\|B/\nu^{k/t}-U\|_F\ge c_{t,r,U}\nu^{-\min(k,r)/(2t)},\qquad c_{t,r,U}>0.$$

## Why it works

CHECKED. First let $k\le r$, $\xi=\nu^{k/t}$, $D=U^{-1}B/\xi-I$. Then $\det(I+D)=1$ forces $|\mathrm{tr}\,D|\le C_t\|D\|_F^2$ for small $D$ by the minor expansion. Clear denominators of $U^{-1}$ by $q$. Since $q\xi(t+\mathrm{tr}\,D)$ is integral,
$$\mathrm{dist}(qt\xi,\mathbb Z)\le q\xi C_t\|D\|_F^2.$$
The increasing sequence $qt\nu^{k/t}$ crosses infinitely many half-integers with increments tending to zero. Along first crossings the distance is eventually at least $1/4$. Large errors already suffice. For $k>r$, the Smith form gives integral $\nu B^{-1}$ with multiplicities exchanged. Its normalization is the inverse of the original normalization, and inversion is locally Lipschitz at $U$.

## Limits

CHECKED. At $t=2,r=1,U=I,\nu=w^2$, the matrix with diagonal $w,w$, upper entry zero and lower entry $-1$ has the specified Smith data and normalized error $1/w$. The subsequence restriction matters. I did not check the matching upper rates.

## Tried on

- **Yang–Mills (2026-12-26)** — ARGUED, no direct use. There is no corresponding rational spacing for the Wilson pressure.
- **Sharp prescribed Smith-form approximation** — ARGUED, open in §6.3 for $\min(k,r)/\gcd(k,t)\ge3$. A stronger obstruction would have to exploit more than this one tangent functional.
