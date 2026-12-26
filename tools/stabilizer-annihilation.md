---
name: Killing supports by stabilizer quotients
does: Turn a stratification by stabilizer kernels into a finite product of Euler classes annihilating supported cohomology.
use_when: The group need not be abelian and different strata admit different quotient representations.
kind: local-to-global
field: Equivariant oriented cohomology
status: proved
checked: CHECKED by hand here, the support induction and the exponent for a refined filtration.
source: https://arxiv.org/pdf/2612.39878 §§2.1–2.3, 3.4, Lemmas 3.11–3.14 and Theorem 3.3, pp. 13–16
found: 2026-12-26
---

## Statement

**PROVED.** Let a complex reductive algebraic group \(G\) act on a smooth \(G\)-quasi-projective complex variety \(X\). Use equivariant oriented ring cohomology with exact localization for nested supports, the smooth-support module structure over the cohomology of the support, and natural Euler classes vanishing on positive-rank trivial bundles. Write \(E_G(X)_Z=E_G(X,X\setminus Z)\).

Let \(Z\) be invariant closed. On each of finitely many invariant locally closed pieces covering \(Z\), suppose all geometric stabilizers lie in a fixed closed normal \(N_j\) and choose a positive-dimensional representation \(V_j\) of \(G/N_j\). Some product of powers of the \(e_G(V_j)\) annihilates \(E_G(X)_Z\). In particular apply this with the entire open complement of \(X^H\) as ambient and support, for \(H\) normal. Inverting these classes identifies cohomology supported on \(X^H\) with that of \(X\).

## Why it works

**PROVED.** Refine into smooth strata with smooth geometric quotient. On such a stratum \(Y\) the orbit relation is covered smoothly by \(G\times Y\). Its stabilizer scheme is reduced, so pointwise containment suffices. Modding out by \(N_j\) gives a \(G/N_j\)-torsor over \(Y/G\). The associated bundle descends, and a further finite stratification trivializes it. **CITED** generic slices and descent of affine torsors. Each refined support quotient now sees zero Euler class.

**CHECKED.** For \(A\to B\to C\) exact at \(B\), \(sC=tA=0\) implies \(tsB=0\) by lifting \(sb\) to \(A\). Thus one factor per refined stratum suffices, including repeats. This uses no splitting. I did not reprove the generic slice theorem or the geometric descent inputs.

## Limits

**ARGUED.** A stabilizer normally generating \(G\) leaves only trivial actions on that piece. Inverting a zero or nilpotent Euler class gives a vacuous result. Check the coefficient ring separately.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, failed as direct localization.** A noncentral torus in \(SU(2)\) normally generates the group. A generic commuting pair under simultaneous conjugation already blocks a nontrivial quotient of this kind. No positive integral estimate follows.
