---
name: Centering a divergence primitive on complete flow lines
does: Find the least uniform multiplier solving a divergence constraint and bound the energy of the associated potential field.
use_when: A nonnegative source has bounded total integral along almost every orbit of a solenoidal flow.
kind: bound
field: Gravitational magnetohydrodynamics
status: proved
checked: CHECKED by Codex by integration along trajectories, a converse and orthogonal projection
source: https://hexagonmath.org/2612.07016v1 §§2–3, loading lemma and static theorem
found: 2026-12-26
---

## Statement

PROVED. Let \(B\) be bounded and Lipschitz on \(\mathbb R^3\), divergence free, with flow \(\Psi_s\). Let \(0\le\rho\in L^1,\ C>0\), and \(\mu(x)=\int_{\mathbb R}\rho(\Psi_s x)ds\). The equation \(\operatorname{div}(hB)=C\rho\) in distributions has a bounded solution exactly when \(\mu\in L^\infty\), with minimum norm \(C\|\mu\|_\infty/2\). If also \(B\in L^2,\rho\in L^{6/5}\), the square-integrable gradient field \(g\) of divergence \(-C\rho\) satisfies
\[
 \|g\|_2^2+\|g+hB\|_2^2=\int h^2|B|^2\le(C^2/4)\int\mu^2|B|^2
\]
for the centered choice.

## Why it works

CHECKED. Set \(h=(C/2)(\int_{-\infty}^0-\int_0^\infty)\rho(\Psi_s x)ds\) on finite lines and zero on the invariant exceptional null set. Translation along lines gives \(h(\Psi_t x)-h(x)=C\int_0^t\rho(\Psi_s x)ds\). Volume invariance gives the weak equation. Conversely transport compact tests by the inverse flow and integrate the weak equation to recover the same identity at fixed times. Intersect over integers and compare \(-n,n\). Monotone convergence gives the lower norm bound. Finally \(g+hB\) is divergence free, hence orthogonal to the gradient \(g\).

## Limits

CITED existence of the finite-energy Newtonian field by the Sobolev inequality. Gas on recurrent lines can invalidate boundedness. I did not check the dynamic, filament or relativistic extensions.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED. The direct periodic analogue fails for a nonzero nonnegative action density. Integrating the divergence on a torus gives zero. Centering the source changes its sign and invalidates the optimality calculation.
