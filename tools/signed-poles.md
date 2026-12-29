---
name: Counting negative directions by signatures of transfer poles
does: Recover the inertia of a constrained inverse covariance sum including reverse crossings and endpoint kernels.
use_when: A determinant detects singularities but negative region weights allow a crossing to undo an earlier loss.
kind: algebraic
field: Statistical mechanics
status: proved
checked: CHECKED by Codex (two bordered eliminations and a reverse-crossing example).
source: https://hexagonmath.org/2612.07476v1 Static zeta identity and Recovering the negative index, signed pole theorem
found: 2026-12-27
---

## Statement

PROVED (matrix form). Work over the reals. Let $W$ be block diagonal, a nonzero scalar times identity on each block, $U$ symmetric block diagonal on the same blocks, $I+U>0$, and $E^\top WE=I$. Put
$$P=EE^\top W,\quad T=(P-I)U,\quad K=\ker E^\top W,\quad B=W|_K,\quad H(v)=E^\top W(I+vU)^{-1}E.$$
For each real eigenvalue $\lambda\ge1$ of $T|_K$, use the **generalized** eigenspace and denote its restrictions by $T_\lambda,B_\lambda$ with inertia $(p_\lambda,q_\lambda)$ of $B_\lambda$ (positive, negative). Then
$$
n_-(H(1))=\sum_{\lambda>1}(q_\lambda-p_\lambda)
+q_1-n_-(B_1(I-T_1))-\dim\ker(I-T_1).
$$
Absent terms are zero. In the Kikuchi application, $E$ copies a statistic to every region containing it, weights sum to one over its occurrences and $I+U$ is the regional covariance after standardizing each statistic block. Drop zero-weight occurrences.

## Why it works

CHECKED. Border $W(I+vU)$ by $WE$ and its transpose with zero lower diagonal. Eliminating the first block gives negative count $n_-(W)+n_+(H(v))$. Pairing a complement of $K$ with multipliers gives $\dim\operatorname{im} E+n_-(B(I-vT|_K))$. Here $\operatorname{im}E$ is positive and $I-vT=(I-P)(I+vU)+P$, identifying the kernels by $x\mapsto(I+vU)^{-1}Ex$. The restricted transfer is self-adjoint for $B$. Primary spaces are orthogonal. For $\lambda>1$ shrinking the nilpotent part to zero never makes the endpoint form singular, so its negative count becomes $p_\lambda$. Retain the full endpoint block at equality.

## Limits

CHECKED. Two matched copies of the complete graph on eight vertices have an antisymmetric constant adjacency mode of eigenvalue 6. Its numerator $1-6r+7r^2$ changes sign twice before $r=3/4$. A raw pole count miscounts. No equivalence to a physical evolution or a message convergence rate follows.

## Tried on

- Yang–Mills (2026-12-27). ARGUED, diagnostic only. Check a proposed signed local entropy Hessian on the actual constrained tangent space. Abandon any identification of these poles with a mass if the operator is only a variational Hessian. Physical time transfer needs its own argument.
