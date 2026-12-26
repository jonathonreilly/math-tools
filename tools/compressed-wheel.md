---
name: Compressed variance for a rooted four-cycle
does: Bound an averaged four-cycle in a common random environment by a fractional biclique moment.
use_when: A common neighbour tilts all four spins and independent edge estimates lose strictness.
kind: comparison
field: Extremal statistical mechanics
status: proved
checked: Codex rederived the lost square, the moment comparison and strict constant.
source: https://hexagonmath.org/2612.08238v1 §§2–3, wheel proposition
found: 2026-12-26
---

## Statement

PROVED. Take a finite space with strictly positive probability $\mu$ and a symmetric nonnegative kernel $W$ of row mean one. All operators act in $L^2(\mu)$. Assume $A=J-W\succeq0$ with $J$ averaging. Write $s=\operatorname{tr} A^4$, $K$ for the expectation of the product of edge weights on $K_{3,3}$ under iid spins, and $R(x)$ for that on a four-cycle with four iid spins of law $W(x,i)\mu_i$. Then
$$K\ge(1+3s)^2,\qquad E_\mu R\le1+(1+22/(3\sqrt3))s\le K^{8/9}.$$
The last inequality is strict for $A\ne0$.

## Why it works

PROVED. Put $D_x=\operatorname{diag}W(x,\cdot)$, $P=I-J$, $B_x=P(D_x-I)P$. In $D_x^{1/2} W D_x^{1/2}$ the positive rank-one part costs at most one in the fourth trace. Min–max bounds the rest by $\operatorname{tr}(AD_x)^4\le\operatorname{tr} A^4(I+B_x)^4$ by cyclic Hilbert–Schmidt Cauchy–Schwarz. Since $|A(i,j)|\le1$ by positivity and the diagonal bound, use $(1+b)^4\le1+4b+11b^2$ on $[-1,1]$.

CHECKED. Expanding the middle $I-J$ gives
$$E B_x^2=P\operatorname{diag}(A^2(i,i))P-A^2\preceq\lambda P-A^2,\quad\lambda=\|A\|.$$
The subtracted kernel is exactly the row covariance. Now $EB=0$, $\operatorname{tr} A\le1$, so $\operatorname{tr} A^6\ge\lambda^6\ge\lambda^3s$. Maximize $\lambda-\lambda^3$ on $[0,1]$. Separately $K=ET^3$ for the common-neighbour weight $T=E_u W(x,u)W(y,u)W(z,u)$ of three spins. $ET=1$, $ET^2=E_{i,j}(1+A^2(i,j))^3\ge1+3s$ by the Gram cube, and $(ET^2)^2\le K$. The linear coefficient $16/3$ from convexity beats $1+22/(3\sqrt3)$.

## Limits

ARGUED. The upper estimate uses the sign on the whole nonconstant spectrum. The compression identity itself needs only symmetry and row normalization. I did not check the graph induction or the quantitative stability rate.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED — failed for the full bound. A positive nonconstant transfer eigenvalue gives a negative direction for $J-W$. Keep the covariance subtraction separately for a centered boundary tilt. Kill that use if the subtracted square vanishes on the actual fluctuation space or leaves an extensive trace. The identity also holds in abelian examples.
