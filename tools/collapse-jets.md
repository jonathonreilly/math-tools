---
name: Holomorphic Gaussian cancellation at graph collapse
does: Extract a finite differential operator at fixed edge ratios and exclude noncritical form degrees.
use_when: Heat-kernel derivatives appear singular but their multipliers are antiholomorphic linear forms.
kind: multiscale
field: Perturbative quantum field theory
status: proved
checked: CHECKED by hand the normalization, derivative identity and dimension count.
source: https://arxiv.org/pdf/2612.36741v1 §3.3 Proposition 3.24 Step 1 pp. 65–66, equation (3.43)
found: 2026-12-29
---

## Statement

PROVED analytic step. Fix a connected loopless graph with $m\ge1$ edges, $b+1$ vertices, reduced incidence $B$ (delete a root), positive ratios $\lambda_e$ summing to one and integer $N\ge1$. Put $q=Nb$, $M_0=B\operatorname{diag}(1/\lambda_e)B^T$, $w=(M_0\otimes I_N)\bar z/\rho$, $z\in\mathbb C^q$. For a fixed polynomial $G$, smooth $F$ with bounded derivatives including order zero, and real $k$,
$$\rho^{-k}\int e^{-z^Tw}G(w)F(z)\,d^{2q}z
=\frac{\pi^q\rho^{q-k}}{(\det M_0)^N}
\big[(G(\partial_z)F)(0)+o(1)\big]\qquad(\rho\downarrow0).$$
In the paper's collapse form each edge supplies $N$ differentials split between relative antiholomorphic variables and $m-1$ ratio differentials in total. Thus $k=Nm-(m-1)$ relative differentials. A nonzero restriction requires $m-1=N(m-b)$.

## Why it works

CHECKED. $M_0$ is positive definite. Since $\partial_z w=0$, repeated holomorphic integration by parts replaces each $w_i$ by $\partial_{z_i}$ acting only on $F$. Scale $z=\sqrt\rho\,y$ and use Gaussian normalization. With $k>q$ exterior degree already kills the term. For $k<q$ the integrated expression tends to zero. At equality the surviving jet is evaluated on the diagonal.

## Limits

CHECKED. Absolute values before integration erase the cancellation. Real differentiation would create extra contractions. This fixed-ratio statement does not control corners. The smooth extension in Proposition 3.14 uses CITED estimates. I did not verify all odd signs or the master equation.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED untested. Test a holomorphic polarization on a pair of overlapping plaquettes. A derivative hitting another multiplier produces a contact term and defeats the direct count. No nonperturbative gap implication.
