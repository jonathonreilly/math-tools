---
name: Exact preservation of finite rational trace tests
does: Hide a small conjugate pair by shifting finitely many real levels while preserving every specified trace.
use_when: A positivity inference rests on finitely many exact spectral statistics.
kind: counterexample
field: Spectral inverse problems
status: proved
checked: CHECKED the Jacobian argument and its positive real variant (assistant)
source: https://hexagonmath.org/pdf/2612.07477v1 Proposition 8.5, pp. 40–41
found: 2026-12-26
---

## Statement

PROVED. Let $x_i>0$ be an infinite summable sequence with sum below one, and take a finite family of real rational functions regular on $[0,1]$ with $f(0)=0$. Fix $0<\sigma<1/2$. For all large $T$ one can insert $q=1/(1-(\sigma+iT)^2)$ and $\bar q$ and move finitely many original entries by $O(T^{-2})$, keeping them positive, preserving every sum $\sum f(x_i)$ exactly and retaining absolute sum below one. The Newton determinant of the new sequence has a nonreal zero, incompatible with a positive Hausdorff functional.

## Why it works

CHECKED. Include $f(t)=t$ and choose a basis. Its derivatives are linearly independent since all functions vanish at zero. The evaluation vectors of these derivatives on the sequence span the full coordinate space by the identity theorem at the accumulation point zero. Select a square nonsingular submatrix. The inverse function theorem then absorbs the real vector $2\Re f(q)$ of size $O(T^{-2})$. The determinant is the normally convergent product of the linear factors. Apply the integer multiplicity criterion to exclude positivity.

## Limits

The original list must supply enough distinct levels, and the construction leaves the class of positive operators. CHECKED. Inserting a small **positive** real level works by the same argument with real perturbations and stays positive. This alone cannot insert a large eigenvalue near one. No arithmetic assertion about zeta zeros is needed.

## Tried on

- Yang–Mills mass gap (2026-12-26) · ARGUED · Failed as a refutation of Wilson gap tests. Transfer positivity excludes the conjugate pair, and a new tiny positive level is high energy. Useful for ruling out uniqueness claims based on finitely many probes. Untested for stronger constraints.
