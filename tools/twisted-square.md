---
name: Rigidity of linear conjugacies of twisted squaring
does: Recover a unital algebra isomorphism and a constrained cube-root factor from one quadratic map.
use_when: Two real-linear models intertwine squaring composed with an involution but need not preserve the unit.
kind: rigidity
field: Algebraic dynamics
status: proved
checked: CHECKED the polarization and odd-dimensional rigidity deduction by hand.
source: https://arxiv.org/pdf/2612.36311v1#page=14 PDF pp. 14–16, §4, structure and rigidity theorems
found: 2026-12-28
---

## Statement

**PROVED in multicomplex algebras, CHECKED in this form.** Let $A,B$ be commutative associative unital real algebras with involutive algebra automorphisms $s,t$. A real-linear bijection $P$ satisfies $P(s(x)^2)=t(Px)^2$ for every $x$ iff $P=\xi L$ with $\xi^3=1$, $t(\xi)=\xi^2$ and $L$ a unital algebra isomorphism satisfying $Ls=tL$.

Suppose further that $P$ maps the span of an odd number of orthonormal elements $u_i$ isometrically onto the span of orthonormal $v_i$ of the same count. Suppose all their squares are $\pm1$ and $1$ together with the $v_i v_j$ for $i<j$ are linearly independent. Then $\xi=1$ and $P$ acts there by signed permutation.

## Why it works

**CHECKED.** Polarize to get $P(sx\,sy)=t(Px)t(Py)$. Set $y=1$. Surjectivity shows $t(\xi)$ for $\xi=P1$ is invertible. Then $\xi=t(\xi)^2$ implies $t(\xi)=\xi^2$ and $\xi^3=1$. Substituting back gives $P(xy)=\xi^2 P(x)P(y)$ and $L=\xi^2P$ works. The converse uses $\xi^4=\xi$. Orthogonality gives $\xi^2\sum u_i^2=\sum v_i^2$. Neither signed sum is zero, so $\xi^2$ is a real cube root. Expand each image square to kill all cross coefficients by independence.

## Limits

The isometry assumption in the second part is substantive. The paper obtains it by a character norm identity in its specific algebras. I did not check the whole class enumeration. In a noncommutative algebra polarization gives a symmetrized product.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No use seen. The noncommuting holonomy product loses exactly the bracket information in this polarization.
