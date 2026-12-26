---
name: Bordered eigenvalue systems for moving quadratic forms
does: Find critical points and scalar level crossings of a quadratic form with parameter-dependent inverse weight.
use_when: Both the moment vector and covariance vary, and a search must retain disconnected intervals or tangencies.
kind: algebraic
field: Econometrics and numerical linear algebra
status: proved
checked: Codex eliminated the blocks, checked normalization and tested a singular-weight failure.
source: https://arxiv.org/abs/2612.40205 §III pp. 10–14, (15)–(21), and §V pp. 27–28
found: 2026-12-26
---

## Statement

PROVED. On an open $\Theta\subset\mathbb R^d$ let $g:\Theta\to\mathbb R^r$ and symmetric positive definite $W:\Theta\to\mathbb R^{r\times r}$ be $C^1$. Set $Q=g^TW^{-1}g/2$. A point is stationary iff, for every $j$, the following matrix is singular at that same point (subscript means partial derivative):
\[
 L_j=\begin{pmatrix}W&0&g\\ W_j&W&g_j\\g_j^T&g^T&0\end{pmatrix}.
\]
If an interior global minimum is attained, minimize over these tuples. For $c>0$, $2Q=c$ iff $cW-gg^T$ is singular. On a real interval with finitely many such roots, keep all roots and precisely those intervening open intervals where a single test value gives $2Q<c$. With $g$ of polynomial degree at most $J$ and $W$ of degree at most $2J$, both systems have degree at most $2J$.

## Why it works

CHECKED. An eigenvector with last component zero would vanish by the two diagonal blocks. Normalize to $(\lambda,\lambda_j,1)$. The first two rows solve $W\lambda=-g$ and its derivative, the last gives $-2Q_j=0$. For levels, conjugate by $W^{-1/2}$ to obtain a scalar identity minus a rank-one matrix. Continuity fills the intervals, retaining even isolated contacts.

## Limits

At $W=0,g=0$ in one dimension every level matrix is singular and the criterion is undefined. Boundary minima require separate treatment. No certification of complete numerical root finding, nor of the inferential assumptions, is implied.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, open as a finite test for proposed bounds of the form $g^TW^{-1}g$ in a coupling parameter. Check positivity of the Gram matrix on the whole interval first. A gauge null vector or a crossing lost under truncation invalidates the test. No cutoff-uniform reduction obtained.
