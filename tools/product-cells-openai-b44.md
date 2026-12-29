---
name: Logarithmic area control by product cells
does: Absorbs opposite directional stretches with a small relative increase in area for each cell separately.
use_when: Each patch must travel at a single center velocity even though the linearized field stretches one eigenvector.
kind: comparison
field: Geometric measure theory
status: proved
checked: Codex checked the ratio, Taylor tolerance and packing fraction
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finite-cylinder-approximation-of-ruled-sets-September-27-2026/main.pdf §4, Cell area and dilation and One cell and its cylinder
found: 2026-12-26
---

## Statement

**PROVED.** Let $D\subset\mathbb R^2$ be compact, $|\partial D|=0$, $V$ continuously differentiable near it and $h,M>0$. Suppose $DV(p)$ has real eigenvalues $\pm\lambda_p$ with $0<M\lambda_p<1$ on $D$. For any $e>0$ the points $(x,p_1+xV_1(p),h(p_2+xV_2(p)))$ for $p\in D,\ |x|\le M$ admit a finite cylinder cover of total perpendicular area at most $h\int_D J_h(V)+e$, $J_h(v)=(1+v_1^2+h^2v_2^2)^{-1/2}$, with bounded open bases.

The useful local unit is $G=p+\rho L_p Q_\tau\subset D$, $L_p$ the matrix of unit eigenvectors and $Q_\tau=\{|z_i|\le1,\ |z_1z_2|\le\tau\}$. Replace $Q_\tau$ by $P=\{|z_i|<3,\ |z_1z_2|<(1+\gamma)\tau\}$. For fixed $\gamma,\tau>0$, $(1+\gamma)\tau<1$, and all sufficiently small $\rho>0$ uniformly in $p$, this enlarged intercept covers the entire motion of $G$ when translated by $xV(p)$.

## Why it works

Linearized coordinates are multiplied by $1\pm x\lambda_p$, individually bounded by two and with product in $[0,1]$. In the scaled eigenbasis the Taylor error tends uniformly to zero because compactness and distinct eigenvalues bound $\|L_p^{-1}\|$. **CHECKED** coordinate errors $u<\min(1/2,\gamma\tau/5)$ increase the product by at most $4u+u^2$. Integrating the sections of a hyperbolic cross gives
\[
 |P|/|Q_\tau|=(1+\gamma)\frac{1+\log(9/((1+\gamma)\tau))}{1+\log(1/\tau)}.
\]
Choose $\gamma$ small, then $\tau$ small, then $\rho$. To pack, use interior grid squares covering half the open remainder and place cells of scale one eighth of the side at their centers. Each round removes fraction at least $\inf|\det L_p|\,|Q_\tau|/128$. Cover the remaining null set by small squares of arbitrarily small total area, using intercept disks of radius $2\sqrt2(1+M\sup\|DV\|)$ times side. Compactness selects a finite subcover from the open cylinders.

## Limits

The relative area estimate is logarithmic in aspect ratio. Cells may be nonconvex. The null-boundary hypothesis is used by interior packing and the strictly positive eigenvalue by the uniform change of coordinates. For a nilpotent shear use the separate moving-square construction.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, untested as a local bound only. Product cells could absorb a pair of reciprocal stretches in block coordinates. Reject if the eigenbasis becomes singular or if the number of repetitions times the logarithmic error is unbounded. No action-specific mechanism seen.
