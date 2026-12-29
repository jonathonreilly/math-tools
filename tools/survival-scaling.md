---
name: Constrained scaling with unknown surviving mass
does: Recover the missing column equation and solve each coupled Newton system by a single scalar elimination.
use_when: Source mass is fixed and destination proportions apply after edge-dependent loss with a free sink.
kind: algebraic
field: Optimal transport
status: proved
checked: CHECKED by the reader, the constraint, elimination and a one-column counterexample.
source: https://arxiv.org/pdf/2612.40052 §3.1, (3)–(5), pp. 5–6 and App. E, pp. 28–30, 35
found: 2026-12-26
---

## Statement

**PROVED** Take finite positive row masses $\mu_i$, positive target proportions $\nu_j$ summing to one, survival factors $0<m_{ij}\le1$ for $j>0$, finite costs including a sink $j=0$, and $\epsilon>0$. Minimize $\sum\pi_{ij}[c_{ij}+\epsilon(\log\pi_{ij}-1)]$ over nonnegative plans with row sums $\mu_i$ and $C_j=\sum_i m_{ij}\pi_{ij}=\nu_j S$ where $S=\sum_{j>0}C_j$. With $K=e^{-c/\epsilon}$ entrywise, the unique minimizer is characterized by feasibility and
\[
\pi_{i0}=u_iK_{i0},\quad \pi_{ij}=u_iK_{ij}e^{m_{ij}\ell_j},\quad \nu^T\ell=0,\quad u_i>0.
\]

## Why it works

**CHECKED** Allocate half each row to the sink and the remainder proportionally to $\nu_j/m_{ij}$ for strict feasibility. Entropy forces positivity. A multiplier $g$ on $C-\nu S$ enters only as $g-(\nu^Tg)\mathbf1$, giving the constraint after division by $\epsilon$. Strict convexity gives sufficiency. Normalize rows directly. At fixed $u$ put $F=C-\nu S$, $d_j=\sum_i m_{ij}^2\pi_{ij}$. Linearization gives
\[
\Delta\ell_j=(-F_j+\nu_j L)/d_j,\quad
L=\frac{\sum_j\nu_j F_j/d_j-\nu^T\ell}{\sum_j\nu_j^2/d_j}.
\]
Summing $d_j\Delta\ell_j$ gives $L$ since $\sum F_j=0$.

**CHECKED** One unit row, one unit-survival column, one sink and zero costs give $F=0$ at every split. The entropy optimum splits equally. Fixing the sink fixes $u$, so shifting $\ell$ changes the plan.

## Limits

A zero derivative breaks the solve. Coordinate clipping can leave the hyperplane. The paper analyzes safeguarded updates separately. I did not verify the rate or timing claims.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — No use seen. Sink loss and positive classical routing do not model the signed connected transfer terms.
