---
name: Nonzero spectral weight from a centered trace field
does: Turns a short-distance correlation witness into nonempty positive-energy spectrum.
use_when: A lower gap bound could hold vacuously if there were only a vacuum.
kind: logic
field: Axiomatic quantum field theory and formalization
status: proved
checked: Codex checked the spectral implication and the role of the zero slot by hand. No proof replay.
source: https://arxiv.org/abs/2612.40437 Propositions III.1 and III.3, Theorems IV.3 and V.2
found: 2026-12-26
---

## Statement

**PROVED.** Assume a Hilbert-space reconstruction with strongly continuous spacetime translations, joint spectrum in the closed forward cone, unique invariant vacuum up to scalar, and field maps such that vanishing of every smeared operator of a field implies the field is zero. Suppose the smeared vacuum expectations of $\Theta$ vanish. At the selected character suppose ordered Euclidean correlations vanish whenever any inserted field is zero and the two traces at spatial zero and times $\pm r/2$ satisfy
$$
 \lim_{r\downarrow0}r^8\log^2(1/r)\,C(\Theta,\Theta)=3\dim\mathfrak g/\pi^4>0 .
$$
Then the joint spectral projection of $\{p^0>0\}$ is nonzero.

## Why it works

**CHECKED.** If the projection vanished, the cone would force all spectral weight to the origin. Every vector would be invariant, so the space would be one-dimensional. Centering kills the smeared operators there. Faithfulness implies $\Theta=0$, contradicting the selected Euclidean correlation.

## Limits

**CITED.** A boundary-value integral defined to be zero for nonintegrable functions does not by itself give the vanishing of correlations at a zero field. The paper separates an analytic counterexample from the full collection of axioms. **CHECKED.** Positive energies could still accumulate at zero.

## Tried on

- Yang–Mills mass gap (2026-12-26). **ARGUED · conditional.** Check multilinearity for the actual hierarchy and use the same normalization on both sides of reconstruction. A missing zero-slot rule or faithfulness blocks this route. This supplies a witness only, with the common positive rate still open.
