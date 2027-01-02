---
name: Schur reduction in the observation range before tangent projection
does: Replace an indefinite projected Newton system by two positive Gram systems even when the observation normal operator lacks an inverse.
use_when: State and adjoint trial spaces vary independently and discrete inf-sup stability is unavailable.
kind: comparison
field: PDE-constrained optimization
status: proved
checked: CHECKED by hand completeness via an explicit isomorphism and equivalence for the continuous step.
source: https://arxiv.org/pdf/2612.36709v1 §4.2 pp. 11–13 equations (4.19)–(4.37)
found: 2026-12-29
---

## Statement

PROVED reduction using a CITED range construction. Take real reflexive Banach spaces $Y,P$, Hilbert spaces $H,U$, an isomorphism $A:Y\to P^*$ and bounded $M:Y\to H$ with dense range, $C:U\to P^*$. For $r_1=M^*h$, $r_2\in P^*$ solve
$$M^*My+A^*p=-r_1,\qquad Ay-CC^*p=-r_2.$$
Set $D=(A^*)^{-1}\operatorname{ran} M^*$ and $T=(M^*)^{-1}A^*$ on $D$. Solve for $p\in D$ against every $v\in D$ by
$$ (Tp,Tv)_H+(C^*p,C^*v)_U=\langle r_2,v\rangle-(h,Tv)_H.$$
Recover $y=A^{-1}(CC^*p-r_2)$. If $H$ embeds continuously in $P^*$ and this right side before inversion belongs to $H$, minimize $\|Ay-(CC^*p-r_2)\|_H^2$ on $A^{-1}H$. Restrict these two variational solves successively to finite tangent spans within their domains, checking the same data condition after projection. The matrices are positive semidefinite, positive definite after adding $\lambda I$ with $\lambda>0$.

## Why it works

CHECKED. $T^{-1}=(A^*)^{-1}M^*$ is bounded on all of $H$, so the sum-of-squares norm on $D$ is equivalent to $\|T\cdot\|_H$ and complete. Riesz gives $p$. Substitution gives $(My+h+Tp,Tv)=0$ for all $Tv\in H$, proving the first equation. This avoids an inverse of $M^*M$ and squares neither the entire saddle system nor its large penalty block.

## Limits

ARGUED. Parameter redundancy still makes Gramians singular. Quadrature and regularization change the step. The paper tests numerical performance. I have not checked those experiments or convergence of the neural iteration.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED no direct use. A coercive state isomorphism on the physical quotient would need its own uniform estimate. A null gauge direction already defeats the unprojected hypothesis.
