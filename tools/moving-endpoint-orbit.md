---
name: Tilted orbit tests from moving the endpoint
does: Restrict taut path energy to a family of affine perturbations of one quadratic form on integral adjoint orbits.
use_when: A one-parameter group acts isometrically on the right but the desired orbit test contains a linear term.
kind: rigidity
field: Lie group geometry
status: proved
checked: Codex by hand, translated velocity, parity of circle representations and extremum argument
source: https://arxiv.org/pdf/2612.40737v1, §6, Lemma 6.1, pp. 28–30
found: 2026-12-26
---

## Statement

PROVED. Let G be compact connected with a left-invariant metric Q(P·,·), Q an invariant inner product and P positive self-adjoint. Assume every point is taut over the field of two elements, meaning path energy to each regular endpoint is perfect Morse. If [P,ad U]=0, on each adjoint orbit of a nonzero scalar multiple of X with exp(2πX)=1,
$$f_U(Y)=Q(PY,Y)+2Q(PU,Y)$$
is Morse–Bott with even index, nullity and coindex. Local minima form a single connected global minimum manifold and likewise for maxima.

## Why it works

CHECKED. Scale Y and U together to treat integral generators. Send a based loop η to η(t)exp(tU). The left velocity is Ad_{exp(−tU)}(v+U), v the loop velocity. Thus the energy is invariant under shifting the loop parameter and rebasing by left translation. Fixed loops are homomorphisms, and their energies are π times f_U plus a constant. CITED. The full critical sets and parity use earlier tautness results at possibly singular endpoints. Averaging sends tangent vectors to fixed ones and preserves the first variation. Nontrivial real circle representations have even dimension, so parity passes to the fixed Hessian spaces. On a connected compact orbit no positive-index handle can join components since its negative sphere has dimension at least one. Apply also to −f_U.

## Limits

The drift must commute in the stated sense. Generic perturbations do not. I did not independently rebuild the path-space Morse–Bott input or the case analysis applying the tests.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No use seen without a taut path functional. Adjoint invariance of a single-link metric would leave the interacting Wilson measure uncontrolled. Untested.
- Higher-rank taut metric rigidity (2026-12-26). ARGUED. Find an allowed U creating a nonglobal local minimum for each candidate nonscalar P. First test whether the commuting drift space is even nonzero.
