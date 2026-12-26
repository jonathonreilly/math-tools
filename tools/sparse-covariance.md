---
name: Graph-supported covariance cancellation
does: Find the sharp Karcher mean correction to a sum of prescribed diagonal blocks on an allowed graph.
use_when: Cross terms are free to choose but nonedges must vanish and the full covariance must stay positive.
kind: construction
field: Operator inequalities
status: proved
checked: Codex checked the Schur product, coefficient and scalar obstruction in finite dimension
source: https://hexagonmath.org/2612.08387v1 Lemma 8.1, Theorems 9.1 and 11.1–11.2, pp. 20–22, 26–27
found: 2026-12-26
---

## Statement

PROVED, finite matrix version. Let $G$ be a finite simple graph, $A_i$ positive definite of common size, $p_i>0$, $\sum p_i=1$. Write $L$ for the unique positive solution of $\sum p_i\log(L^{-1/2}A_iL^{-1/2})=0$. Seek a positive semidefinite block matrix $K$ with $K_{ii}=A_i$, zero on nonedges off diagonal, and
\[
 \sum_{ij}K_{ij}\le \sum_i A_i-cL.
\]
The largest $c$ uniform over inputs is $\prod_i p_i^{-p_i}$ if a symmetric nonnegative edge matrix $Q$ with zero diagonal and row sums $p$ exists, zero otherwise. With such $Q$ one can also require $K\le(1-\lambda_{\min}(P^{-1/2}QP^{-1/2}))\operatorname{diag}(A_i)$, $P=\operatorname{diag}(p)$.

## Why it works

PROVED. First complete the diagonal $B_i=A_i/p_i$ to $Z\ge0$ whose weighted off-diagonal sum dominates the Karcher mean of $B$. For each positive definite separating weight $W$ use the Gram factors $W^{-1/2}(W^{1/2}B_iW^{1/2})^{1/2}$. Lemma 8.1 bounds the trace of the mean of the conjugated inputs by the trace of their log-Euclidean mean using the entropy inequality at the Karcher solution. Split the averaged logarithm over edges with probabilities $2Q_{ij}$ for $i<j$. Log-trace-exponential convexity, Golden–Thompson and AM–GM bound this trace by the weighted pair trace. Congruence covariance and compact convex separation give one $Z$ for all $W$. CITED inputs include Karcher mean properties and Golden–Thompson.

CHECKED. Take $K=(P-Q)\circ Z$ blockwise. The normalized Laplacian bounds give both PSD inequalities, and rescaling the Karcher equation supplies precisely $\prod p_i^{-p_i}$. Scalars $A_i=p_i$ force sharpness. Infeasibility gives $x_i+x_j\ge0$ on edges and $p\cdot x<0$. With $A_i=t^{-2x_i}$ each allowed cross term is bounded by one while the mean diverges.

## Limits

An existence theorem for a selectable coupling. It does not bound an already specified covariance. The arbitrary von Neumann algebra extension was not checked.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, untested. Consider a variational bound allowing a free coupling of block fluctuations. Reject if the Wilson joint law fixes the off-diagonals or the sector weights have no feasible $Q$. Even feasible cancellations are group-blind unless the admissible blocks use the action.
