---
name: Iterated tangent test for leaf dimension
does: Computes a leaf intersection dimension locus by at most one more radical rank test than the ambient constraint dimension.
use_when: An integrable horizontal system meets a singular incidence variety and first derivatives overcount.
kind: local-to-global
field: Algebraic geometry
status: proved
checked: Codex checked the persistent-component argument and a false tangency
source: https://hexagonmath.org/2612.05845v1 §§5.2–6.1, Lemma 6.1 (19–20)
found: 2026-12-22
---

## Statement

PROVED · Let \(D\) be a regular algebraic foliation on a smooth complex variety, \(B\) a nonempty closed subvariety, \(r\ge1\). Set \(B_0=B_{\rm red}\) and
\[
 B_{i+1}=\{x\in B_i:\dim(T_xB_i\cap D_x)\ge r\}_{\rm red}.
\]
After at most \(\dim B+1\) strict reductions this is exactly the set where the germ of \(B\) on the local leaf has dimension at least \(r\). Use minors of the derivatives of radical generators along \(D\). When auxiliary flat parameters describe an incidence, impose constraints on their **initial** values only after stabilization, then project.

## Why it works

CHECKED · A qualifying analytic germ survives by testing smooth points and closing. On any retained irreducible component, away from intersections and singularities, a Frobenius submersion restricted to the component has kernel dimension at least \(r\). On its maximal-rank open sets the fibers therefore have dimension at least \(r\). Upper semicontinuity of local fiber dimension extends this to the component. Such components are permanent. Every nonpermanent descendant must drop dimension at each step.

## Limits

For horizontal lines and \(B=\{y=x^2\}\), \(r=1\), the first pass retains the origin. The next pass removes it. Keeping the nonreduced tangent equations can miss that drop. The bound counts rounds, with no control of radical cost. I did not check the separate Hodge-theoretic equivalence of the incidence and Betti loci.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Untested as a diagnostic for flat directions of complexified holonomy constraints. A rank jump of the gauge distribution at reducibles breaks regularity. Even a surviving complex leaf gives no estimate on its real Gibbs weight.
