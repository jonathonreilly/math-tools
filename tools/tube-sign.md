---
name: Confinement by a relative first integral in a curved tube
does: Construct a compactly supported solenoidal field trapping a thin tube at logarithmically small energy.
use_when: An approximate momentum changes under curvature but its derivative can be made proportional to itself.
kind: construction
field: Magnetic flows
status: proved
checked: CHECKED by Codex by deriving the cancellation and checking the radial energy estimate.
source: https://doi.org/10.5281/zenodo.25645757 Layer 5, file 03, Theorem V and Lemmas 3.2–3.3, PDF pp. 177–179.
found: 2026-12-28
---

## Statement

**PROVED.** Let a smooth embedded closed unit-speed curve in \(\mathbb R^3\) have length \(\ell\), curvature vector \(k\), and unique nearest point throughout its closed \(R\)-tube, with \(R\sup|k|\le1/2\). Given \(0<r\le R/e,\ P,\mu_0>0\), there exists a smooth divergence-free \(B\) compactly supported in the open tube with
\[
 (2\mu_0)^{-1}\int |B|^2 \le 32P^2\ell/(\mu_0\log(R/r)).
\]
Every unit-speed solution \(x''=x'\times B(x)/P'\), \(0<|P'|\le P\), meeting the closed \(r\)-tube stays in the open \(R\)-tube for all time.

## Why it works

Write \(y\) for displacement from the nearest point, \(\rho=|y|,\ n=y/\rho,\ \tau\) for the tangent, \(h=1-k\cdot y\). Set \(B=P\,\operatorname{curl}(w(\rho)\tau)\), extending the potential by zero. **CHECKED.** Differentiating the nearest-point equation gives \(\nabla s=\tau/h\). Thus \((B/P)\times\tau=-w'n+wk/h\). For \(v=x',q=P/P'\), the radial terms cancel in
\[
 F=v\cdot\tau+qw,\qquad F'=(v\cdot k)F/h .
\]
The sign of \(qF\) must be positive at the core if \(w>1\) there, negative on a shell where \(w<-1\). Continuity of the flow precludes a crossing in either direction.

Put \(L=\log(R/r)\). In the variable \(u=\log(\rho/r)\), interpolate linearly through \((0,1),(2L/3,-1),(L,0)\), constant on both tails. Shorten the transition slightly, mollify, then increase amplitude slightly for strict signs. The unsmoothed derivative cost \(\int \rho w'^2=9/L\). The angular integral with Jacobian \(h\) kills the cross term, and the added radial cost is bounded by
\((2/\sqrt3)\|k\|_\infty^2 R^2(e^{-2L/3}/2+9/(4L^2))\).
Multiply the two costs' sum by \(\pi P^2\ell/\mu_0\). For \(L\ge1\), \(Le^{-2L/3}\le 3/(2e)\) leaves strict room below 32 after multiplying by \(L\). Smoothing preserves the budget by convergence in the weighted energy.

## Limits

Vanishing cost requires shrinking the inner radius at fixed curve. Tube density in a ball does not imply trapping the ball. The tangent potential need not have zero curl on the core.

## Tried on

- Yang–Mills (2026-12-28), ARGUED. No direct use. This abelian example warns that trapping trajectories near a dense thin set says little about the full distribution of states.
- Complete magnetic shielding of a ball (2026-12-28), ARGUED. Thickening many tubes would require simultaneous control of the reach and interactions between their curls. The thin-tube estimate alone fails that test.
