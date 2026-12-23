---
name: A boundary switch from the harmonic covariance difference
does: Bounds the effect of a Gaussian boundary change on an interacting interior by diagonal covariance differences in a collar.
use_when: The boundary is far away, the two precisions agree inside and an interacting second moment is Gaussian dominated.
kind: comparison
field: Constructive field theory
status: proved
checked: Codex checked the Schur extension and edge identity, and improved the tilt constant by hand. The source image count was not independently audited.
source: https://hexagonmath.org/pdf/2611.00369v2 Lemma 23.1, pp. 218–220.
found: 2026-12-22
---

## Statement

**PROVED · finite graph form.** Let $C_0,C_1$ be two positive definite free covariances restricted to a common finite set $V$, $\Delta=C_0-C_1\succeq0$. Write $K=C_1^{-1}$ with form $\sum_{\{x,y\}}c_{xy}(u_x-u_y)^2+\sum_x m_x u_x^2$, $c_{xy}\ge0$. Choose $\eta=1$ on $H\subset V$ with $K\Delta=0$ in the rows where $\eta\ne0$. In two probability laws weight the free marginals on $H$ by the same nonnegative interaction, possibly with auxiliary variables integrated against the same measure. Assume finite positive normalizers and $\mathbb E_0[AA^T]\preceq C_0[H,H]$ for the interior vector $A$. Set
\[
 M=C_1[H,H]^{-1}-C_0[H,H]^{-1},\quad
 \tau=\mathrm{tr}(M C_0[H,H]).
\]
Then $0\le\tau\le\frac12\sum_{\{x,y\}}c_{xy}(\eta_x-\eta_y)^2(\Delta_{xx}+\Delta_{yy})$.
For $\Theta\in L^2(P_0)$ the source bound for the absolute change is $\|\Theta\|_2\sqrt{e^\tau-1}$.

**CHECKED · sharpening.** One can use $\|\Theta-\mathbb E_0\Theta\|_2\sqrt{e^{\tau/2}-1}$.

## Why it works

**CHECKED** For $Y\sim N(0,\Delta)$ the vector $KY$ vanishes on the cut-off support. The trace is the expected minimum $K$-energy extending $Y_H$. Try $\eta Y$. Subtract $\langle\eta^2Y,KY\rangle=0$ to leave only edge terms $c_{xy}(\eta_x-\eta_y)^2Y_xY_y$. Bound their expectations by the diagonal average. The change of law is the normalized tilt $\zeta=e^{-A^TMA/2}$ with $0<\zeta\le1$. Jensen gives $\mathbb E_0\zeta\ge e^{-\tau/2}$ and $\mathbb E_0\zeta^2\le\mathbb E_0\zeta$. Apply Cauchy–Schwarz to the centered observable and tilt.

**PROVED** In CP the unit-width cut-off gives $\tau\le 9\,\mathrm{vol}_\epsilon(N_2(H))\sup\Delta_{xx}$ for three components. First exit of a killed walk and reflected images give a bound on $\tau$ of order $\mathrm{vol}_\epsilon(N_2(H)) D^{-1} e^{-3m_\epsilon D/2}$, $m_\epsilon=2\operatorname{arsinh}(\epsilon\mu_0/2)/\epsilon$, for a cubic buffer of width $D+3$, $D\ge\max(1,3/\mu_0)$, $\epsilon\le\min(1/\mu_0,1/4)$.

## Limits

**CHECKED** The sign of an observable change needs a separate correlation inequality. The cut-off trick avoids charging a full trace of the rough interior field. Without order, harmonicity or second-moment domination it needs revision. The exponential consequence in CP uses a positive regulator.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open at a constrained scale.** Test two ordered boundary precisions in a common gauge at fixed coarse field. First check whether the difference solves the same equation where the cut-off is nonzero, including block penalties. Failure of that identity or a growing second moment defeats the bound. A nonlocal block penalty would add a commutator term.
- **ARGUED · Removing the scalar QED₃ photon regulator (2026-12-22), open for uniform control.** Sending the regulator to zero at fixed buffer already loses this exponential argument.
