---
name: Closing a long exchange by a common Rayleigh test
does: Turn quadratic inequalities at nonnegative fields into a single exchange power sum without a prefactor.
use_when: Many alternative exchanges have unequal weights and a bound by the largest partner loses a factor.
kind: algebraic
field: Lorentzian polynomials and matroid theory
status: proved
checked: Pinned recursion, exponents and Hölder step in the positive case (Codex, by hand)
source: https://hexagonmath.org/2612.08279v1 Theorem 1 and §4 equations (8)–(10), Lemma 3
found: 2026-12-26
---

## Statement

PROVED. Here is the strictly positive multiaffine case. Give every $d$-subset of a finite set a positive weight $w$. For every common $(d-2)$-subset $C$ write $w_{ij}=w(C\cup\{i,j\})$. Require, for distinct $e,f$ outside $C$ and all nonnegative fields on the remaining labels,
$$w_{ef}\sum_{i<j} w_{ij}t_it_j\le(\sum_i w_{fi}t_i)(\sum_i w_{ei}t_i).$$
Given two $d$-sets $X,Y$ with $s=|X\setminus Y|\ge2$ and $e\in X\setminus Y$, let $L=w(X)w(Y)$ and $P_i=w(X-e+i)w(Y-i+e)$ for $i\in Y\setminus X$. For $b_s=(s-1)\log 2/\log s$, $P=1+b_s$,
$$L^{1/P}\le\sum_i P_i^{1/P}.$$

## Why it works

For $s=2$ minimize the field bound divided by $t_1t_2$. For larger $s$ choose another $f\in X\setminus Y$. Put $A_i=w(X-e+i)$, $u_i=w(X-f+i)$, $z_i=u_i/A_i$, $d_{ij}=w(X)w(X-e-f+i+j)/(A_iA_j)$. Write $h=1+b_{s-1}$, $a_i=P_i^{1/P}/\sum P_i^{1/P}$ and $\lambda=L/(\sum P_i^{1/P})^P$.

CHECKED. Exchange $e$ between $X-f+j$ and $Y$ with $j$ now common. Multiplication by $w(X)$ and division by $A_j$ inside the powers give $(\lambda z_j)^{1/h}\le\sum_{i\ne j}a_i^{P/h}d_{ij}^{1/h}$. The field $t_i=a_i/A_i$ gives $\sum_{i<j}a_ia_jd_{ij}\le Z=\sum_i a_i z_i$. Multiply each row by $x_j a_j^{1/h}$ with $x\ge0$ of unit $\ell^Q$ norm, $Q=h/(h-1)$. Hölder over unordered pairs bounds the sum by $Z^{1/h}$ times the $\ell^Q$ norm of $(x_i y_j+x_j y_i)_{i<j}$ for $y_i=a_i^{(P-1)/h}$. Lemma 3 bounds this last norm by one because $y$ has unit norm of exponent $h/(P-1)$. Optimizing $x$ gives $\lambda Z\le Z$. See [the orientation inequality](edge-orientation.md) for the norm input.

## Limits

The source also handles zeros, repeated slots and fewer feasible alternatives. Those reductions and the sharp norm estimate were not verified here. Pairwise tests on just two active field entries do not supply the common-field step.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct application seen. Before attempting this on a surface polynomial, test its first quadratic link on the positive orthant. Constraints giving exactly two disjoint allowed pairs and no cross-pair already violate the inequality.
