---
name: Exact cooling obstruction from vanishing compression
does: Determine the common sign and null space of two thermal energy responses without diagonalizing the patch.
use_when: A subspace has zero internal hopping although it couples to the exterior.
kind: bound
field: Free fermions
status: proved
checked: Codex derived the common compression directly from the hyperbolic tangent.
source: https://hexagonmath.org/2612.06583v3 §§1–2 independent-set theorem
found: 2026-12-26
---

## Statement

PROVED. Let $h$ be bounded self-adjoint, $E$ project onto a finite patch with $EhE=0$, and $0<\beta<\infty$. Write $P=(1+e^{\beta h})^{-1}$ and $Q=1-P$. On $\operatorname{ran}E$,
$$EhQE=-EhPE\succeq0,\qquad\ker(EhQE)|_{\operatorname{ran}E}=\operatorname{ran}E\cap\ker h.$$
Thus neither of the paper's single creation or annihilation jump tests can yield a negative thermal energy response there.

## Why it works

The paper integrates the derivative $h^2PQ$ from zero temperature parameter. CHECKED by another route. Both compressions equal $\frac12 E h\tanh(\beta h/2)E$. The scalar multiplier is positive off zero. Its spectral integral vanishes exactly for vectors in the zero eigenspace.

## Limits

Strict positivity gives no uniform lower constant. A single internal bond permits a negative direction at sufficiently small $\beta$ by continuity. No claim about nonlinear jumps, arbitrary Lindblad evolution or the numerical length scaling.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no application seen. A positive transfer operator vanishing in compression already annihilates the patch. The sign-changing one-body generator is essential here.
