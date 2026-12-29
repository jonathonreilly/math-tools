---
name: Quadratic monomial lift without spurious positive cycles
does: Reduce multiplicative polynomial dynamics to quadratic degree while retaining the periodic orbits and adding only stable transverse directions.
use_when: A monomial embedding has unwanted invariant fibers that could carry false periodic solutions.
kind: construction
field: Polynomial differential equations
status: proved
checked: Codex checked cancellation in ratio coordinates and the Floquet block by hand.
source: https://doi.org/10.5281/zenodo.25646724 §5.3, pp. 14–15, Lemma 5.3
found: 2026-12-26
---

## Statement

PROVED. On \(X_j>0\) take \(X'_j=X_j p_j(X)\) with rational polynomials of degree at most \(b\ge1\). Use \(u_0=1,\ u_{e_j}=X_j\) and one positive variable per monomial of degrees 2 through \(b\). Let \(L_j=\sum_\nu [X^\nu]p_j\,u_\nu\). Set \(X'_j=X_jL_j\). For each higher \(\alpha\), choose \(e_i\le\alpha\), \(\beta=\alpha-e_i\), and set
\[
 u'_\alpha=u_\alpha\sum_j\alpha_jL_j+X_i u_\beta-u_\alpha .
\]
Every positive periodic solution, including a constant one, lies on \(u_\alpha=X^\alpha\). Original positive solutions lift uniquely on that graph. Along a nonconstant cycle of period \(T\), each new variable adds a transverse multiplier \(e^{-T}\) and all old transverse multipliers remain.

## Why it works

CHECKED. Divide by the actual monomial along the lifted trajectory. The logarithmic derivative cancels exactly, leaving \(R'_\alpha=R_\beta-R_\alpha\) for \(R_\alpha=u_\alpha/X^\alpha,\ R_{e_i}=1\). Induction forces every periodic ratio to be one. In these coordinates the derivative is block triangular and the ratio block has diagonal \(-1\).

## Limits

Requires positive coordinates. The graph is invariant, while disconnected boundary dynamics are uncontrolled. No global boundedness for arbitrary data follows from this lemma. The full decision reductions were not verified.

## Tried on

- Hilbert's sixteenth problem (2026-12-26) ARGUED, limited. Can transport positive cycles to quadratic systems, but dimension grows. This fails the planar requirement.
- Yang–Mills (2026-12-26) ARGUED. No direct use for a self-adjoint transfer operator.
