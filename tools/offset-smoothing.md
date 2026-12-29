---
name: One-sided smoothing from the accessible boundary
does: Replace a rough boundary from inside while retaining a strict lower bound on outward mean curvature.
use_when: Only points touched by interior balls are regular and inclusion matters more than convergence of boundary area.
kind: construction
field: Geometric analysis
status: proved
checked: Codex checked the projection radius inequality, curvature signs in the ball model and order of the three lengths. Focal endpoints not independently checked.
source: OpenAI math [260.10 §7, inward approximation using two distance levels](https://github.com/openai/math/blob/25d68c071b/preprints/Conformal-flow-and-the-Riemannian-Penrose-inequality-with-minimizing-frontiers-September-27-2026/paper.pdf)
found: 2026-12-28
---

## Statement

**PROVED** Let $\Omega$ be open in a Riemannian manifold smooth near its compact full boundary $\Sigma$. Suppose the points of $\Sigma$ touched by geodesic balls in $\Omega$ form a smooth embedded hypersurface, locally bounding $\Omega$ on that side, with outward mean curvature $\ge\gamma>0$. For every $\epsilon>0$ there exists an open $\Omega_\epsilon\subset\Omega$ with compact smooth boundary such that
\[
 H_{\rm out}(\partial\Omega_\epsilon)\ge\gamma-\epsilon,\qquad
 \Omega\setminus\Omega_\epsilon\subset\{x\in\Omega:d(x,\Sigma)<\epsilon\}.
\]

## Why it works

**PROVED** Put $\rho=d(\cdot,\Sigma)$. Nearest points in a thin collar are accessible. Locally $\rho^2$ is the minimum of squared distances parametrized by a compact smooth patch. **CITED** Rifford’s critical-value result supplies small $s$ with $0\notin\partial_C\rho$ on $\rho=s$, where $\partial_C$ denotes the Clarke differential.

**CHECKED** At such a level $|p|\ge\eta>0$ for every generalized gradient. Semiconcavity gives $\langle\nu,\log_x y\rangle\le(C/\eta)d(x,y)^2$ for proximal outward normals of $F=\{\rho\ge s\}\cap\Omega$ and nearby $y\in F$. If $x,y$ were distinct nearest points at distance $a$, squared-distance expansion would require $2aC/\eta\ge1/2$. Thus there is positive reach at fixed $s$.

**PROVED** Enlarge $F$ by $\tau$ smaller than its reach and $s$. At a unique normal, push an interior touching test out by $s-\tau$ and apply Riccati comparison to get $H\ge\gamma-C_R s$ with $\operatorname{Ric}\ge-C_R g$. Multiple normals give an angular arc, hence a curvature at least $1/(2\tau)$, while exterior balls bound the other curvatures below by $-C_F$. Finally mollify the $C^{1,1}$ offset as a graph over a fixed smooth transverse approximation. Bounded second derivatives make the coefficient commutator small.

## Limits

**CHECKED** For a Euclidean ball of radius $R$, the new radius before smoothing is $R-s+\tau$, increasing outward curvature. Choose $s$ first, then $\tau$, then the smoothing radius. Neither reach nor $C_F$ is uniform in $s$. No area convergence follows from the displayed conclusion alone.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — No direct use. A one-sided enlargement of a field cutoff would also need a bound for the weight of the removed configurations.
- **ARGUED** Penrose comparisons at singular horizons (2026-12-28) — Use when enlarging the conductor increases capacity with the desired sign. Check every accessible component first.
