---
name: Closing periodic counting recursions with a catalytic variable
does: Turn bounded downward jumps of an unbounded counter on a periodic path into an algebraic growth constant.
use_when: Concatenation tracks a finite phase and an unbounded nonnegative balance, with a bounded amount spent at each closing step.
kind: counting
field: Quiver moduli and algebraic generating functions
status: proved
checked: Codex checked the missing time factor, specialization and radius exponent. The algebraicity theorem is cited.
source: https://arxiv.org/pdf/2612.37252 §4.1, (4.2)–(4.5), (4.21), (4.29)–(4.30), Prop. 4.12 and §§5–6, Lemmas 6.20–22
found: 2026-12-29
---

## Statement

PROVED with a CITED algebraicity input. Let $m\ge3$ be integral. Label edges of a directed $L$-cycle by a word starting with E and containing N, $L\ge2$. Let $E,N$ also denote the respective zero-one adjacency matrices, rows for starts. In matrices over $\mathbb Q[u][[t]]$ set $\Delta f=(f(t,u)-f(t,0))/u$, $B=(1+\Delta)^m$ entrywise. Suppose counts with start and end indices obey, with $G_{m+1}=0$,
\[
 G_0=t B(G_1)N,\qquad
 G_j=t\binom mj E+G_j(tuE+uG_0)+t B(G_{j+1})N,\quad 1\le j\le m .
\]
Here parentheses following $G_j$ denote ordinary matrix multiplication. There is a unique solution and every entry is algebraic over $\mathbb Q(t,u)$. In particular $H=(G_0)_{00}(t,0)=\sum_{n\ge1}c_n t^{Ln}$ is algebraic. If $c_n>0$ and $n^{-1}\log c_n\to qF$ with $q$ a positive integer and $0<F<\infty$, then $e^F$ is algebraic.

## Why it works

CHECKED. $\Delta^k$ drops precisely balances below $k$ and shifts the others down by $k$. The binomial operator buys any subset of $m$ labels. In the only product lacking an explicit $t$, replace $G_0$ by its first equation. Entrywise all $(m+1)L^2$ equations are now $G_i=tQ_i(u,G,\Delta G,\ldots,\Delta^mG)$ with polynomial right factors. Recursion gives uniqueness. CITED · Notarantonio–Yurkevich for one catalytic variable gives algebraicity. Remove the maximal common power of $u$ from a cleared polynomial before setting $u=0$. The cycle forces lengths divisible by $L$. The radius $R=e^{-qF/L}$ is a positive singularity by nonnegativity and must annul a leading coefficient or discriminant of a square-free defining polynomial. Thus $(e^F)^q=R^{-L}$.

## Limits

The hard combinatorial input is an unambiguous decomposition. In §§2–4 the paper cuts colored gradings at nodes and reverses extensions to obtain this recurrence. I have not audited all those bijections, the prior growth theorem for coprime slopes or the accompanying formal files. A second unbounded counter would fall outside the cited result.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. Untested for periodic spin-foam strips. First construct two partial foams with the same counter and end phase but different continuation weights. Distinct recoupling channels already threaten this compression. Fixed-width algebraicity by itself gives no width-uniform bound.
- Hankel positivity of the paper's connected counts (§8, 2026-12-29) · ARGUED. Test whether the algebraic branch has a positive Stieltjes representation. Algebraicity alone does not force the signs.
