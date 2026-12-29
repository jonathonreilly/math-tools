---
name: Ricci alignment with an exact shear remainder
does: Use the momentum constraint to subtract the unavoidable part of shear from expansion variance.
use_when: The divergence of a trace-free tensor is prescribed by a scalar gradient.
kind: bound
field: Geometric analysis
status: proved
checked: Codex derived the square completion directly without choosing a York decomposition.
source: https://hexagonmath.org/2612.06695v1 §3 first theorem and §2 sign conventions
found: 2026-12-26
---

## Statement

PROVED. On a smooth connected closed Riemannian three-manifold use normalized volume averages. Let $\theta$ be smooth nonconstant, $\sigma$ smooth symmetric trace-free and $\operatorname{div}\sigma=(2/3)\nabla\theta$. Write $V=\operatorname{Var}\theta$, solve $\Delta\phi=\theta-\langle\theta\rangle$ with $\Delta=\operatorname{div}\nabla$, and put
$$S=2(\nabla^2\phi-g\Delta\phi/3),\quad K=\langle\operatorname{Ric}(\nabla\phi,\nabla\phi)\rangle/V,\quad d=1-3K/2.$$
Then $d>0$ and
$$2V/3-\langle|\sigma|^2\rangle=-KV/d-\langle|\sigma-S/(2d)|^2\rangle.$$
An orthogonal divergence-free trace-free component contributes its whole squared norm to the last loss.

## Why it works

CHECKED. Integrated Bochner gives $\|S\|_2^2=8Vd/3$. Integrating the divergence constraint against $\nabla\phi$ gives $(\sigma,S)=4V/3$, excluding zero $d$. Subtract the orthogonal projection and simplify.

## Limits

The sign is that of a directional Ricci integral in a bound on a spatial average. Negative scalar curvature alone is no sufficiency result. A source current or a boundary adds terms. For constant expansion the expression is just minus the shear norm. No numerical cosmology was checked.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use seen. Replacing the divergence by a covariant one introduces curvature commutators of uncontrolled sign. Even the flat linearization admits commuting modes.
