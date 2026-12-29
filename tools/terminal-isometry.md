---
name: Conservative channel from terminal adjoint tests
does: Recover an isometric input channel even when forward solutions have only weak limits.
use_when: A singular terminal time spoils strong forward convergence but smooth tests have short tails.
kind: decay-and-gaps
field: Vanishing viscosity
status: proved
checked: CHECKED by Codex using a contraction norm inequality and a unilateral shift test. No verification of the constructed dissipative subspace.
source: https://hexagonmath.org/2612.07496v1 — Terminal channels section and terminal adjoint theorem · [TeX 02](../work/02.txt) lines 310, 1420
found: 2026-12-27
---

## Statement

PROVED. On solenoidal \(L^2(\mathbb T^2)\), evolve by \(\partial_t v+P(U\cdot\nabla v)=\nu\Delta v\) with \(P\) the Leray projection, fixed bounded divergence-free \(U\), smooth on every closed prefix of \([0,T)\), \(0<T<\infty\), and unitary inviscid prefix evolution. For terminal maps \(F_\nu\) there is an isometry \(B\) with \(F_\nu^*\to B\) strongly as \(\nu\downarrow0\), hence \(F_\nu\rightharpoonup B^*\) weakly as operators. \(F_\nu B\to I\) strongly. Data losing all energy lie in \(\ker B^*\).

## Why it works

For smooth solenoidal \(\psi\) the adjoint difference from the map stopped at \(t\) costs at most
\(\|\nabla\psi\|_2\int_t^T\|U\|_\infty ds+\nu(T-t)\|\Delta\psi\|_2\)
by integration against an arbitrary unit input. At zero viscosity this gives Cauchy convergence of unitary adjoints. Use fixed-prefix convergence first and density with contractivity. CHECKED. For each \(x\), the squared recovery error is at most \(2\|x\|^2-2\Re\langle Bx,F_\nu^*x\rangle\to0\).

## Limits

CHECKED. Cycle the first \(n\) basis vectors forward, fixing the rest, as adjoints. They converge strongly to the unilateral shift but the forward image of the first vector escapes at norm one. Weak invisibility does not imply loss.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED, diagnostic only. Track adjoints of cutoff identifications on a dense observable set. A unit-norm sequence disappearing from every fixed test defeats inference of a full trace bound from such tests. Euclidean evolution itself lacks the unitary prefix hypothesis.
