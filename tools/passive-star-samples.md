---
name: Minimum point samples for a passive boundary response
does: Identifies the least number of positive interior star weights with a completely positive completion with free diagonal.
use_when: A bilinear boundary energy must be evaluated by products of two voltages at the same point.
kind: construction
field: Electrical networks
status: proved
checked: CHECKED by Codex via row sums and explicit star elimination, including the triangle-free lower bound.
source: https://hexagonmath.org/2612.08200v1, Section Which responses admit pointwise multiplication, Diagonal realization theorem
found: 2026-12-26
---

## Statement

PROVED. Let $\Lambda$ be a connected passive network response (real symmetric, nonpositive off-diagonal, zero row sums and connected conductance graph), $H=\begin{pmatrix}I\\P\end{pmatrix}$ a harmonic extension with interior rows $p_a^\top$, $P\mathbf1=\mathbf1$, $P\ge0$. For diagonal $W$ with interior weights $-\lambda_a$, $H^\top W H=\Lambda$ iff its boundary weights are $P^\top\lambda$ and
\[
\Lambda=\sum_a\lambda_a(\mathrm{diag}(p_a)-p_ap_a^\top).
\]
If the realization can be changed, the least number of interior samples with all $\lambda_a>0$ equals the least column count of $U\ge0$ such that $(UU^\top)_{ij}=-\Lambda_{ij}$ for $i\ne j$.

## Why it works

CHECKED. Apply the identity to constants to force boundary weights. In the forward direction take columns $\sqrt{\lambda_a}p_a$. In reverse discard zero columns, set $s=\mathbf1^\top u$ and connect one new center to terminals with conductances $s u_i$. It has total degree $s^2$ and harmonic weights $u/s$, contributing exactly $-u_i u_j$ off diagonal. Row sums supply the rest. A column support must be a clique, hence a triangle-free graph needs one center per edge, attained by columns $\sqrt{c_{ij}}(e_i+e_j)$.

## Limits

Freeing the diagonal and moving the centers are essential to the minimum statement. This gives an exact representation, without an efficient factorization guarantee. I did not verify the paper’s hardware claims.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED at most a test for a Gaussian block approximation. Check the off-diagonal signs of the proposed boundary form after projection. Any positive entry kills the passive model. A quadratic network alone cannot discriminate nonabelian confinement.
