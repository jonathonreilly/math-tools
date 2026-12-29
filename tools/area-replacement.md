---
name: Energy reduction preserving second iterated integrals
does: Replace an oscillating vector control by a cheaper one with unchanged time moments and all ordered areas.
use_when: A comparison argument only pays if quadratic noncommuting errors cancel exactly.
kind: multiscale
field: Sub-Riemannian geometry
status: proved
checked: CHECKED by the reader, the correction planes, tail budget and mixed terms by hand.
source: https://arxiv.org/pdf/2612.40026 §3, Lemmas 3.1, 3.3–3.4, pp. 8–11 and §4.1
found: 2026-12-26
---

## Statement

**PROVED** There is an absolute $c>0$. For integers $k,N\ge1$, sufficiently small $0<h<h_0(k,N)<1/4$, and $u\in L^2([0,1],\mathbb R^k)$ with mean $m$, there is $v$ with the same $\int t^ju$ for $0\le j\le N$ and all the same $\int_{s<t}u_i(s)u_l(t)\,ds\,dt$ such that
\[
\|u\|^2-\|v\|^2\ge\max(0,c\|\Delta_h^2u\|_{L^2(0,1-2h)}^2-h^3\|u-m\|^2).
\]
Here $\Delta_h^2u(t)=u(t+2h)-2u(t+h)+u(t)$ and other norms are $L^2$. For every linear output $B$ and affine function $Q$ of time, $\|B(v-m)-Q\|\le2\|B(u-m)-Q\|$.

## Why it works

**CHECKED** Use the skew primitive $Jf=\int_0^t f-\frac12\int_0^1 f$. With polynomial projection $P_n$, the defect of $\langle Jf,g\rangle$ under projection depends only on the tails above $n-1$ since integration raises degree by one. Its norm there is at most $3\|J(I-P_{n-1})\|\to0$ by compactness.

On the tail span of the coordinates realize this defect as $\langle JRx,Ry\rangle$. Require $\operatorname{ran}R$ orthogonal to moments, the projected control span including affine functions, and its $J$-image, say $b$ constraints. For each skew block of size $\omega$ use a fresh group of $b+1$ invariant two-planes of $J$. A unit $\phi$ with both $\phi,J\phi$ satisfying the constraints exists by dimension. Scale $\phi,J\phi/\|J\phi\|$ by $\sqrt{\omega/\|J\phi\|}$. Only finitely many fixed planes are needed, so $\|R\|\le1/2$ eventually. Then $v=P_nu+R(I-P_{n-1})u$ has no mixed errors. The same linear map fixes affine functions and has norm at most $\sqrt{5/4}$.

Write $T_n=\|(I-P_n)u\|^2$, $M=\lfloor h^{-1/8}\rfloor$. Somewhere in $M<n\le2M$ either $T_n\ge T_{n-1}/2$ and one saves at least $T_n/2$, or $T_{2M}\le2^{-M}\|u-m\|^2$ and one keeps $u$. Two polynomial Markov inequalities bound the low-mode second difference by $O(h^2 M^4)\|u-m\|$, the high by $4\sqrt{T_{2M}}$. Squaring gives the stated loss.

## Limits

No control of third iterated integrals, Jacobian or Gibbs weight. The threshold depends on the dimension and moment count. I did not check all endpoint estimates in §4.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — On a short SU(2) path this preserves the first two terms of ordered transport. **CHECKED** Concatenate commutator loops using the word $[e^{tX},[e^{tX},e^{tY}]]$ with group commutator $aba^{-1}b^{-1}$. Its log begins with $t^3[X,[X,Y]]$, nonzero for independent generators. Thus even exact level-two matching alone fails as a holonomy identity. A probabilistic bound on the accumulated higher terms is open.
- **ARGUED** Smoothness of abnormal minimizers (2026-12-26) — test a third-level replacement against the cubic word above. Open.
