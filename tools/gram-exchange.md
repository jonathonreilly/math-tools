---
name: Moving factors in a unimodular Gram matrix
does: Redistribute two norm factors while preserving a prescribed determinant and producing distinct test directions.
use_when: A marked divisor obstructs averaging but small prime factors can be exchanged without changing the remaining weights.
kind: algebraic
field: Analytic number theory
status: proved
checked: Gram reconstruction, modular lifts and exclusion of double hits by Codex (hand check)
source: https://hexagonmath.org/2612.09526v1 §§2 and 7, orbit lemma and local direction test
found: 2026-12-29
---

## Statement

PROVED. For integer $k>0$ consider primitive $x,w\in\mathbb Z^2$ with $\det(x,w)=k$, $m=x\cdot w>0$, modulo simultaneous orientation-preserving integral rotations. The orbit data $d=|x|^2,e=|w|^2,m$ and $w\equiv cx\bmod k$ correspond bijectively to positive integer triples and units $c\bmod k$ satisfying
$$de=m^2+k^2,\quad k\mid m-cd,\quad k^2\mid e-2cm+c^2d.$$
For positive rational $t$ a unit at every prime dividing $k$, with $td,e/t$ integral, replace the data by $(td,e/t,m,c/t\bmod k)$.

## Why it works

CHECKED. The Gram matrix in the basis $x,(w-cx)/k$ has diagonal $d,(e-2cm+c^2d)/k^2$ and off-diagonal $(m-cd)/k$. It is integral positive definite of determinant one. Start with a shortest vector in this metric and shear its basis mate. If the first squared length is $a$, then $1\ge3a^2/4$, forcing $a=1$ and the reduced matrix is identity. The unit condition restores primitivity of $w$. Lift the new residue to $c/t$ **modulo $k^2$**. The last numerator is divided by $t$ modulo $k^2$.

For $c=1,t\equiv1\bmod k$, put $z=(w-x)/k$. The new common norm is $t^{-1}|z-(t-1)x/k|^2$. At a prime away from the denominators and $k$, distinct $t$ residues give independent directions in the linear-algebra sense. A uniform determinant-one change of basis maps each onto a specified projective line with probability $1/(p+1)$ and cannot send both there.

## Limits

Different directions are negatively correlated for this test. Uniform local distribution is a separate analytic issue. A positive new starting point also requires $m>td$. I did not check the final zero-free strip or exceptional-set estimates.

## Tried on

- Yang–Mills (2026-12-29), ARGUED. No direct use seen. Conditional Haar rotation of two color vectors gives no evident arithmetic factor exchange.
