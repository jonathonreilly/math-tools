---
name: Shrinking symplectic commutators against meromorphic integrals
does: Rules out common meromorphic invariants from three return maps with independent quadratic Hamiltonian variations.
use_when: A Laurent argument fails because a conserved quantity may have an essential singularity in a scaling parameter.
kind: rigidity
field: Complex dynamics
status: proved
checked: Codex checked the bracket recursion, shrinking-domain estimate and local commutation argument. The particular continuation paths were not reconstructed.
source: https://doi.org/10.5281/zenodo.25648821 §§3–5, pp. 4–6, especially (6)
found: 2026-12-26
---

## Statement

**PROVED** in the return-map argument. On a complex bidisk take three area-preserving holomorphic local maps and their inverses, jointly holomorphic on a common slightly larger bidisk for \(\epsilon\) near zero. Assume each is identity at zero parameter, with first variation a Hamiltonian vector field vanishing at the center whose quadratic Hamiltonian parts form a basis of the binary quadratics. After shrinking the parameter disk, outside a countable set there is no nonconstant common meromorphic invariant on the bidisk (invariance wherever defined).

## Why it works

**CHECKED.** Replace \((f,g,h)\) by the three cyclic commutators. A leading term of order \(m\) in each map yields brackets at order \(2m\), up to sign. Bracketing identifies the exterior square of the three binary quadratics with their space, as seen on \(y^2,yq,q^2\). Higher jets cannot affect these linear vector-field parts. Every word has some displacement coefficient nonzero as a holomorphic function of the parameter. Exclude its discrete zero set for each word.

For sup displacement at most \(\delta\) including inverses, shrink radius by \(\sigma>8\delta\). Comparing \(fg\) and \(gf\) after the two inverse steps and applying Cauchy bounds gives \(8\delta^2/\sigma\) for a commutator and its inverse. Take \(\sigma_n=R2^{-n-2}\) and \(\delta_0/\sigma_0<1/32\). Ratios then obey \(r_{n+1}\le16r_n^2\), so the words approach identity on a common half-radius bidisk. Near a regular point of an invariant \(I\), write area as \(dI\wedge d\theta\). All late words become translations of \(\theta\) by functions of \(I\), hence commute locally. The identity theorem contradicts the next nonidentity triple.

## Limits

In the application four loops have a common unwanted translation. Composing with the inverse of the first cancels it before testing quadratic independence. One needs a regular invariant on a common chart, but no regularity of the integral in the scaling parameter at zero. This concerns first integrals, not trajectory chaos.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), no use identified.** Noncommutation of gauge transports does not imply a contraction estimate.
- **ARGUED · Meromorphic integrability of Hamiltonian systems (2026-12-26), untested elsewhere.** Test whether common drift cancels and whether the three quadratic residues span before iterating.
