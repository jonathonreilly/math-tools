---
name: Adaptive tests on a tree of Hilbert spaces
does: Combine many local bilinear witnesses into one global witness with error additive in depth.
use_when: A single test cannot work for all branches, but branch tests can be combined approximately.
kind: multiscale
field: Operator theory
status: proved
checked: Codex checked a coordinate-free version by Cauchy–Schwarz and summed the error budget.
source: https://github.com/anthropics/formal-math/blob/main/isp-hilbert-spaces/paper.tex §§4–5 and DEVIATIONS.md R5–R6, F2
found: 2026-12-22
---

## Statement

**CHECKED** abstract form of the **PROVED** argument. On nested Hilbert spaces $K_0\subset\cdots\subset K_N$, suppose the linear maps $V_j^\pm:K_j\to K_{j-1}$ fix $K_{j-1}$ pointwise and $\frac12\sum_\pm\|V_j^\pm u\|^2\le\|u\|^2$. Let $\mathcal B_j$ consist of contractions on $K_j$ and include zero. For every $j>n\ge1$ assume any two $B_\pm\in\mathcal B_{j-1}$ can be realized to operator error $\gamma_j$ in $\mathcal B_j$ as
\[
\tfrac12\sum_\pm (V_j^\pm)^* B_\pm V_j^\pm.
\]
At level $n$ suppose every pair $x,y$ of norms $\le2$ with $\|V_n^-x\|,\|V_n^+y\|\ge1/2$ admits $B\in\mathcal B_n$ with $\Re\langle Bx,y\rangle\ge\mu>0$.

For $v,w\in K_N$ of norms at most one and within $1/8$ respectively of $a,b\in K_{n-1}$ of norms in $[7/8,1]$, one $A\in\mathcal B_N$ gives
\[
\Re\langle Av,w\rangle\ge \mu/2-\sum_{j=n+1}^N\gamma_j .
\]

## Why it works

A random independent fair choice at each level maps $v$ back to $x$ at level $n$ with $\mathbb E\|x-a\|^2\le1/64$. Use the **same** choices for $w$. With probability at least $1/2$ both errors are below $1/4$, so both tests pass since $7/8-\sqrt2/4>1/2$. Choose the witness *after* seeing the branch and zero on failures. The exact average has the desired pairing. Reassemble from the leaves. If child errors have norm at most $e$, the averaged error tested against unit $u,z$ is at most $e(\mathbb E\|Vu\|^2\mathbb E\|Vz\|^2)^{1/2}\le e$. This avoids a factor two at each level.

## Limits

Choose the coarse level **before** sending $N$ to infinity. In the paper $\gamma_j\le 2^{-j-2}\min_{i<j}\mu_i$, so the tail costs at most $\mu_n/4$. Polynomial approximation in the limiting operator is separately needed. Strong convergence alone does not control polynomials whose degrees increase. The Lean route in R6 pays twice the projection error. No replay here.

## Tried on

- **Yang–Mills (2026-12-22) — ARGUED, open.** Test whether two gauge-invariant coarse boundary insertions chosen by a common block label can be realized by one admissible finer insertion. Measure the split error on a pair of orthogonal flux sectors first. A positive per-scale floor defeats this summation. A lower bound on a pairing also has the wrong direction for decay unless used in a contradiction.
