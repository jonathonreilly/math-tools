---
name: Harmonic conjugacy of four distance blocks
does: Eliminate the radii of four orthogonal blocks and classify collinear centers with a two-distance path pattern.
use_when: A dimension bound turns on whether interblock distances can be realized on one center line.
kind: rigidity
field: Euclidean distance geometry
status: proved
checked: Codex eliminated the squared radii and substituted the reciprocal centers.
source: https://hexagonmath.org/2612.07593v1 §4, path partitions and harmonic lemma, §5 deficit table
found: 2026-12-28
---

## Statement

PROVED — Let four nonempty finite blocks have centers on one Euclidean line and radii $r_i\ge0$ in mutually orthogonal directions perpendicular to the line. Thus $D_{ij}^2=r_i^2+r_j^2+(h_i-h_j)^2$ for every cross distance in an isometric line coordinate. Require
$$D_{12}=D_{23}=D_{34}=A,\quad D_{13}=D_{14}=D_{24}=B,\quad A\ne B.$$
Then after translation, reflection and common rescaling, the centers are $(-1,\lambda,1/\lambda,1)$ with $\lambda\notin\{0,1,-1\}$. Writing $\rho=r_1^2$, the other squared radii in these units are
$$\rho+(\lambda+1)(3-\lambda),\qquad
\rho+(\lambda+1)^2(2\lambda-1)/\lambda^2,\qquad
\rho+2(\lambda^2+1)/\lambda.$$
Conversely any such parameters giving nonnegative squares, including $\rho$, realize the pattern with suitable orthogonal blocks.

## Why it works

CHECKED — Put $u_i=r_i^2+h_i^2$, so squared distances are $u_i+u_j-2h_ih_j$. Eliminate $u_i$ from the four comparisons to obtain
$$(h_1+h_4)(h_2+h_3)=2(h_1h_4+h_2h_3),\quad A^2-B^2=2(h_3-h_1)(h_2-h_4).$$
Equality of the outer centers forces the latter product to vanish. Normalizing the outer pair now gives $h_2h_3=1$. Substitution gives $u_2=u_3=\rho+3+2\lambda$, $A^2=2\rho+4(1+\lambda)$ and $B^2=2\rho+2(1+\lambda)^2/\lambda$, verifying all six comparisons.

## Limits

Cross distances alone do not ensure that every triple determines exactly two distances. Each block must itself satisfy the condition, and no internal distance may equal a cross distance incident to that block. CITED — Gallai partitioning and the two-color triangle Ramsey bound underlie the reduction in the paper. I did not check the entire period-20 classification.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No use seen. An exact two-distance condition on the relevant states would already impose far more structure than reflection positivity gives.
