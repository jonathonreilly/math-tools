---
name: Hook extraction and a negative Schur face
does: Read a hook coefficient and certify a negative monomial from two specializations of a symmetric kernel.
use_when: A bigraded character is accessible on one letter and to first order in a second letter.
kind: algebraic
field: Algebraic combinatorics
status: proved
checked: Codex checked the coefficient subtraction, minor signs and highest-weight witness.
source: https://arxiv.org/pdf/2612.36091v1 pp. 6–8, Lemma 2.1 and Corollary 2.2
found: 2026-12-28
---

## Statement

PROVED · Over a commutative rational algebra let $R=\sum_{|\rho|=|\tau|}r_{\rho\tau}s_\rho[U]s_\tau[V]$ degreewise. Set $V=x+y$ (two letters), let $A$ specialize symmetric functions, and put $K=\prod_{v=x,y}\sum_{j\ge0}h_j[A](uv)^j$, using complete symmetric functions. Suppose
$$R[u,V]=K,\quad [e]R[u+e,V]=K(h_1[A](x+y)-uPxy)$$
for independent letters $u,e,x,y$ and scalar $P$. For $a\ge b\ge3$, $n=a+b$, abbreviate $h_j=h_j[A]$. Then
$$r_{(n-1,1),(a,b)}=-\det\begin{pmatrix}h_{a-1}&h_a&h_{a+1}\\h_{b-2}&h_{b-1}&h_b\\1&h_1&P\end{pmatrix}.$$
When $a=b=m$, take $A$ a finite alphabet of at least three ordinary monomials in $q,t$ with nonnegative exponents, $P$ a Laurent polynomial, and positive weights on $q,t$. Order the letter weights $d_1\ge d_2\ge d_3\ge\cdots$ including repeats. If $\deg(h_2-P)<2d_3$ (zero has degree $-\infty$), the top part has weight $(m-1)(d_1+d_2)+2d_3$ and every nonzero coefficient there is negative.

## Why it works

CHECKED · In two variables $u^{n-1}e$ receives exactly one copy each from a row and the hook. Subtract the row given by $u^n$. Extract $x^ay^b$ after multiplying by $1-y/x$. The result is $h_1(h_{a-1}h_b-h_{a+1}h_{b-2})-P(h_{a-1}h_{b-1}-h_a h_{b-2})-(h_a h_b-h_{a+1}h_{b-1})$. Insert $h_2$ in the last corner to identify the negative Jacobi–Trudi term $-s_{(m-1,m-1,2)}$, leaving $(h_2-P)s_{(m-1,m-1)}$. The row-index filling simultaneously maximizes all cell weights by column strictness. The residual product misses that face.

## Limits

Equality of the degree bounds permits cancellation. Virtual negative letters invalidate the tableau sign argument. I did not check the shuffle specialization or the separate Q-Kostka reduction.

## Tried on

- ARGUED · Yang–Mills (2026-12-28) — No direct application. A negative monomial in an auxiliary grading need not give a negative Wilson character coefficient at physical couplings.
