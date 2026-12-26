---
name: Determinant growth under an anisotropic frame budget
does: Lift a unit-budget extremal bound to the product of the leading eigenvalues of any positive budget.
use_when: Each frame can be independently rebased at a determinant cost.
kind: comparison
field: Matrix inequalities
status: proved
checked: Codex checked the multiplier projection and integrated eigenvalue exponents
source: https://hexagonmath.org/2612.08392v1 Theorem 6.1, pp. 15–16
found: 2026-12-26
---

## Statement

PROVED. Let $1\le k\le d$, $V_i:\mathbb C^k\to\mathbb C^d$, $q_i>0$, $q=\sum_{i=1}^nq_i$. Let $D\ge0$ be continuous, $C^1$ wherever positive, with $D((V_i g_i)_i)=D(V)\prod|\det g_i|^{2q_i}$ for all invertible $g_i$. Write $S=\sum V_iV_i^*$ and $M=\max_{S\le I}D$. For $B>0$ with descending eigenvalues $\beta_j$,
\[
 S\le B\quad\Longrightarrow\quad D\le M(\beta_1\cdots\beta_k)^q .
\]

## Why it works

PROVED. Unless $D$ vanishes identically maximize $\log D-kq\log\|X\|_p$ for $X=B^{-1/2}SB^{-1/2}$ and $1<p<\infty$. Scaling permits $\|X\|_p=1$. The gradient in $S$ of the penalty is $Y=kqB^{-1/2}X^{p-1}B^{-1/2}/\operatorname{tr}X^p$. Varying $V_i$ on the right gives $V_i^*YV_i=q_iI$.

CHECKED. Thus $Y^{1/2}SY^{1/2}$ is a sum of projections with weights $q_i$ and norm at most $q$. Its nonzero spectrum equals that of $K=kqX^p/\operatorname{tr}X^p$ by cycling factors. Under $B\mapsto e^{tE}B$ for commuting rank-$m$ projections the Lipschitz optimum has derivative $\operatorname{tr}EK\le mq$ almost everywhere, by freezing an optimizer at differentiability points. Enlarge the bottom eigenvalues to $\beta_k$, start from $\beta_k I$ and raise successive leading subspaces. The cost is $q(k\log\beta_k+\sum_{m<k}m\log(\beta_m/\beta_{m+1}))=q\sum_{j\le k}\log\beta_j$. Send $p$ to infinity to remove the $d^{kq/p}$ loss.

## Limits

Controls volume products. Individual subleading singular values do not follow by division of upper bounds. No independent check of the equality classification elsewhere in the paper.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. A bound on the first few exterior powers still permits an arbitrarily large tail of small excited eigenvalues in a trace. A uniform tail estimate would have to come first.
