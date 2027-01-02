---
name: Integral lifting of commuting current exponentials
does: Transfer integrality and congruences of a formal matrix exponential to divided-power lattices.
use_when: Infinite sums of Lie modes have denominators but a faithful current representation has a rational matrix formula.
kind: algebraic
field: Affine Lie theory
status: proved
checked: Codex checked pivot units, ordered elementary products, diagonal lift and the cyclotomic cancellation.
source: https://arxiv.org/pdf/2612.36219v1 pp. 8–12, Theorem 3.1, Proposition 3.5 and Corollary 3.6
found: 2026-12-28
---

## Statement

PROVED · Let $n\ge2$, $R=\mathbb Z,\mathbb Z[1/n]$ or $\mathbb Z[\zeta_n]$ for primitive $\zeta_n$, $F=\operatorname{Frac}R$, $A=R[t^{-1}][[u]]$. Take an integrable rational module of the derived affine $\widehat{\mathfrak{sl}}_n$ with an integral form stable under all real-root divided powers. Write $M_R$ for scalar extension of that lattice. If $Y\in u\mathfrak{sl}_n(F[t^{-1}])[[u]]$ has commuting coefficients and the ordinary matrix $g=\exp Y$ belongs to $SL_n(A)$, then $\exp(\pi_M Y)$ preserves $M_R[[u]]$. If additionally $g\equiv I\bmod JA$ for an ideal $J$ of $R$, its action is identity modulo $J$.

Example. Put $C=\sum_{i<n}E_{i,i+1}+tE_{n1}$, $X=uC^{-1}$, $Z=\sum_{m\ge1,n\nmid m} X^m/m$. Then $\exp(Z(u)-Z(\zeta_n^a u))$ acts integrally and is identity modulo $1-\zeta_n^a$ for $1\le a<n$. The product over $a$ is $\exp(nZ)$, integral over $\mathbb Z$.

## Why it works

CHECKED · The affine cocycle vanishes on nonpositive modes. Factor $g=LDU$ by elimination since all successive pivots have constant coefficient one. Congruences pass to every Schur complement. Multiply lower elementary factors in increasing row order and upper ones in decreasing column order to avoid cross terms. Write the diagonal via adjacent pairs $(s,s^{-1})$ with $s$ successive prefix products. Lift such a pair by $w(s)w(1)^{-1}$ where $w(s)=x_{12}(s)x_{21}(-1/s)x_{12}(s)$ on the pair. Here $x_{ij}(b)$ acts by the exponential of $bE_{ij}$ expanded modewise in divided powers. Each fixed formal degree uses finitely many commuting locally nilpotent modes. Thus integrality and the identity congruence survive.

The product's right logarithmic derivative is a sum of conjugated root derivatives, the same Lie element in both representations. Faithfulness on currents identifies it with $Y'$. Initial value one and characteristic zero give equality. In the example $X^n=u^nt^{-1}I$, so the scalar correction in $\exp Z=(I-X^n)^{1/n}(I-X)^{-1}$ cancels in the ratio, leaving $(I-\zeta_n^a X)(I-X)^{-1}$.

## Limits

The coefficient of $u^n$ in the single matrix exponential is $(n-1)t^{-1}I/n$, so dropping localization there fails. Mixed positive and negative modes can reintroduce central terms. I did not rebuild the discriminant computation.

## Tried on

- ARGUED · Yang–Mills (2026-12-28) — No direct use. These are formal coefficient statements with no absolute summability, sign or uniform analytic radius for Wilson kernels.
