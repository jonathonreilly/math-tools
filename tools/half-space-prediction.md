---
name: Transfer energies from nested future predictions
does: Turns uniform heat-bath coercivity into a transfer gap without fixing the order of the long-box limits.
use_when: A positive transfer exists in a periodic limit and an update can affect a prediction only at its first slice.
kind: decay-and-gaps
field: Statistical mechanics
status: proved
checked: Codex checked the geometric prefix argument, orthogonality and projection comparison.
source: https://doi.org/10.5281/zenodo.25556016 Lemmas 3–5 and Theorem 6
found: 2027-01-01
---

## Statement

PROVED. Use Wilson weights $\exp(\beta\,\operatorname{Re}\operatorname{Tr}\rho(U_p))$ at fixed $\beta\ge0$ for a finite-dimensional unitary representation of a compact metrizable group. Take a weak limit of periodic boxes in $d\ge2$ with all even lengths at least four tending to infinity. If the unit-rate link redraw generator $H$ has gap $\lambda>0$ above constants in this law, or throughout the approximating sequence, the reflection transfer on the vacuum complement has norm at most
\[
 1-\sqrt{\lambda/(\kappa(\lambda+\kappa))},\qquad \kappa=2(d-1).
\]
For the invariant physical sector one can restrict the argument to invariant functions.

## Why it works

CHECKED. Color by orientation and root parity. Let $h_e=I-P_e$ and $H_c=\sum_{e\in c}h_e$. For the sum $L$ of the class redraw residuals,
\[
 \sum_c\|H_c u\|^2\le\|Hu\|^2+\kappa\langle u,Hu\rangle,\qquad L\succeq H/(H+\kappa).
\]
Noninteracting cross terms are nonnegative. On each face expand the squared norm of the sum of its residuals, which bounds all negative cross terms by the diagonals. Cauchy applied to $\langle v,Hu\rangle$ after inserting each class residual on $v$, then $u=(H+\kappa)^{-1}v$, proves the second inequality. The finite argument works unchanged with varying nonnegative face couplings.

If a centered past cylinder sees energy up to $r$, its successive future conditional expectations $g_j$ have norms squared $N_j\ge c e^{-2rj}$ by testing against a translated reflection. A positive shift of the initial slice can be absorbed in $c$. Only spatial links on the initial future slice see a redraw residual. Within each class residuals from different slices are orthogonal by commuting redraws and each squared norm is at most $d_j=N_j-N_{j+1}$. Thus $L[\sum_{j\le n} w_jg_j]\le\kappa\sum w_j^2d_j$. With $W_j=\sum_{i\le j}w_i=e^{aj}$ the squared norm is $\sum_{j<n}W_j^2d_j+W_n^2N_n$ by nested projections. For $a>r$ it diverges, so the cost ratio is at most $\kappa(1-e^{-a})^2$ in the limit. Let $a\downarrow r$ and use the class lower bound. Past cylinders are total after reflection. A uniform finite gap passes to cylinder functions and then the closed form.

## Limits

This assumes a gap above constants. Removing all invariants of time shifts may miss distinct phases. No quantitative passage from a single finite box is automatic.

## Tried on

- Four-dimensional Wilson (2027-01-01), CHECKED. Use half the stated trace coupling for the usual half-trace normalization and $\kappa=6$. The finite class comparison survives changing just two cuts, as used in [the diagonal test](diagonal-seam-su2-lattice-2026-12.md).
