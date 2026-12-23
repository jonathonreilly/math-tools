---
name: Retain a Gram constraint while adding a random row
does: Bounds the largest Gram atom recursively by a scalar random sum and two smaller Gram atoms.
use_when: Conditioning on orthogonality destroys the independent signs needed to estimate a new row.
kind: counting
field: Random matrices and combinatorics
status: proved
checked: Codex checked both Hölder exponents, the Fourier factor of two and the one-row base case. No asymptotic constants replayed.
source: https://zenodo.org/records/24853175, 041.pdf §4 Lemmas 4.1–4.2, pp. 9–10
found: 2026-12-22
---

## Statement

PROVED. For an independent uniform sign matrix $A$ with $k\ge1$ rows and $L$ columns let $q_k(L)=\sup_G\Pr(AA^\top=G)$. Take $L=L_1+L_2$ with positive integer parts, integer $p\ge2$, $s=\lfloor p/2\rfloor$, and $1\le a\le\lfloor L_1/p\rfloor$ integral. Let independent $T_j$ have law $\mathrm{Bin}(2s,1/2)-s$ and put $r(T)=\Pr_\epsilon(\sum_{j=1}^a\epsilon_j T_j=0)$ for fresh independent fair signs. Then
\[
 q_{k+1}(L)\le q_k(L)^{1-1/p}q_k(L_2)^{1/p}\,\mathbb E[r(T)^k].
\]

## Why it works

PROVED. Split the columns $A=[B,C]$. Any prescribed inner products with one more row have probability at most $\rho(B)=\int\prod_{b\text{ column of }B}|\cos(b\cdot\theta)|\,d\theta$ on the probability torus. Dropping the $C$ factors is safe. For a prescribed leading Gram $G$, $h(B)=\Pr_C(CC^\top=G-BB^\top)$ has mean at most $q_k(L)$ and maximum at most $q_k(L_2)$. Bound $\mathbb E\rho h$ by Hölder and interpolate $h$ between those two bounds.

CHECKED. Open $p$ copies of the integral for $\mathbb E\rho^p$. Apply Hölder to the $p$ factors sharing a random column $b$. The integrals separate. Taking the root leaves $\int(\mathbb E_b|\cos(b\cdot\theta)|^p)^{L_1/p}d\theta$. Reduce exponents to $2s$ and $a$. The integrand is the characteristic function of $2\sum T_j b_j$. Its integral picks zero, and given $T$ the $k$ coordinates are independent. For $k=1$, $q_1=1$ and $p=2,a=1$ give the bound $1/2$ on the largest two-row atom, while width 3 gives $3/8$.

## Limits

The smaller-width term is essential. Dropping the leading constraint loses the normalization. The scalar moment can be large for small $a$. §§5–6 optimize the induction, and the fixed quadratic width full upper asymptotic remains outside this argument.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED conditional use only. Split an independent interface integral while retaining its unused completion probability. Check whether the conditional layer actually factorizes and whether the smaller volume costs a surface exponential. Open.
- Hadamard conjecture (2026-12-22) — ARGUED a counting upper bound alone cannot force an orthogonal completion. Check lower bounds when the row count approaches the width.
