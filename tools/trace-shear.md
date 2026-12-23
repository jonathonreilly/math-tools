---
name: Reading arbitrary products from determinant jets
does: Realize all quadratics in floor(k/8) to the fourth power variables by linear measurements through order four.
use_when: One needs an affine family in third jets preserving a nondegenerate second jet.
kind: algebraic
field: Algebraic geometry and invariant theory
status: proved
checked: Codex checked trace isometry, cycle uniqueness and the repeated-index square
source: https://hexagonmath.org/2612.05873v1 §4.1 and §6, independent shears and product readout
found: 2026-12-22
---

## Statement

PROVED. Let $k\ge8$, $l=\lfloor k/8\rfloor$, $Z$ the reduced closure of the invertible linear changes of variables of $\det$ on complex $k\times k$ matrices. Write $j_s$ for Taylor data at $I$ through order $s$. There is an affine subspace $L$ of third jets such that $Z\cap j_3^{-1}L\simeq\mathbb A^{l^4}$. Linear functionals of $j_4$ restrict to exactly the polynomials of degree at most two in its coordinates. Further linear sections therefore impose arbitrary quadratic equations including their scheme structure.

## Why it works

PROVED construction. On each of two sides $L_0,R_0$ choose disjoint index groups $P,Q,R,S$ of size $l$. Write $u^{AB}_{ij}=E_{A_{L_0,i},B_{R_0,j}}$, $w=(u)^t$, and abbreviate $AA$ to $A$. For double indices $p,a\in[l]^2$ set
\[
 Ku^P_p=\sum_a x_{pa}w^R_a,\quad Ku^R_a=-\sum_p x_{pa}w^P_p
\]
and repeat with $P,R$ replaced by $Q,S$ using the same variables. Kill the other units. Use $F_x(X)=\det(X+KX)$ and $L=\{j_3F_x\}$.

CHECKED. $K^2=0$, $KI=0$, and $K$ is skew for $\mathrm{tr}(XY)$. Lower jets are fixed. Two lower-block factors in a cubic trace meet cyclically and vanish. For $a=(i,j),b=(h,t)$ the mixed coefficient in directions $u^P_p,u^{QR}_{1j},E_{R_{L_0,i},Q_{L_0,1}}$ reads $x_{pa}$. In directions $u^P_p,u^Q_q,u^{RS}_{it},u^{SR}_{hj}$ the negative mixed coefficient reads $x_{pa}x_{qb}$. Only the alternating trace cycle closes, with four rotations canceling $1/4$ even for a square. Higher powers of the parameters cannot enter order four.

PROVED chart step. For $g=\log(F(I+X)/F(I))$, $H=-D^2g(0)$, define $H(X\circ Y,Z)=D^3g(0)[X,Y,Z]/2$. On the orbit this transports the Jordan product. The degree-$k$ truncation of $F(I)\exp\sum_{j=1}^k(-1)^{j+1}Dg(0)[X^{\circ j}]/j$ reconstructs $F(I+X)$. Regularity where $F(I)\det H\ne0$ extends the identity to the reduced closure. This gives the inverse on the section.

## Limits

The chart needs a unit value and invertible log Hessian. I did not audit the global degree lower bound.

## Tried on

- Yang–Mills (2026-12-22). ARGUED · No direct use. A Wilson integral lacks the finite determinant reconstruction identity.
- Permanent versus determinant (2026-12-22). ARGUED · Untested as a stress test of low-jet obstructions. Universality on a section by itself gives no separation.
