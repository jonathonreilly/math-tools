---
name: Separating finite projective multiplicity from a character
does: Extracts a scalar character and a finite action from an isotypic tensor factor without assuming a lift on the original finite quotient.
use_when: Irreducible factors are understood on a normal subgroup but their multiplicity spaces still carry an action of the stabilizer.
kind: algebraic
field: Representation theory and arithmetic geometry
status: proved
checked: Codex checked the self-twist, evaluation and finite-image arguments. The root-of-unity lifting premise is external.
source: https://doi.org/10.5281/zenodo.25646158 §5, Proposition 5.2, pp. 15–16
found: 2026-12-27
---

## Statement

**PROVED** (group-theoretic step). Work with finite-dimensional continuous representations of a profinite group \(G\) over an algebraically closed characteristic-zero field with its usual complex or \(\ell\)-adic topology. Let \(N\triangleleft G\) be open, \(P\) a representation remaining irreducible on every open subgroup of \(N\), and \(M|_N\) a nonzero sum of copies of \(P|_N\otimes\theta\) for a continuous character \(\theta\) of \(N\). Assume the pullback to \(G\) of the factor set of determinant-one representatives of the resulting projective multiplicity action of \(G/N\) is a continuous coboundary in the roots of unity with **discrete** topology. Then
\[
 M\simeq P\otimes\xi\otimes R
\]
for a continuous character \(\xi\) of \(G\) and a finite-image representation \(R\) of \(G\). The lift may require a larger finite quotient.

## Why it works

**CHECKED** Any self-twist of \(P|_N\) has finite order by determinants. On its open kernel an intertwiner is scalar by irreducibility, hence the twist is trivial. Conjugating \(M|_N\) now gives the same \(\theta\). Take the \(\theta\)-eigenspace \(B\) for \(N\) in \(\operatorname{Hom}(P,M)\), with \(G\) acting by conjugation of maps. It is stable, and evaluation \(P\otimes B\to M\) is an isomorphism by Schur's lemma on the individual copies. As \(N\) acts by scalars on \(B\), projectivization factors through \(G/N\). Determinant-one representatives multiply up to roots of unity. Correct by the inverse trivializing cochain on \(G\). Its image is finite by compactness and discreteness, so this gives a finite-image linear \(R\). The scalar discrepancy with the action on \(B\) is multiplicative, giving \(\xi\).

## Limits

**CITED** The paper uses a Tate vanishing result for the lift and a rank-one classification for the arithmetic nature of \(\xi\). Neither is proved here. A nontrivial projective class on the small quotient need not split there. Nor does the formula assert that \(\theta\) itself extends unchanged.

## Tried on

- **ARGUED** Yang–Mills (2026-12-27), no direct gap use. Resolving a finite component action does not bound the eigenvalues in the multiplicity space.
- **ARGUED** Tate conjecture for products with permuted isotypic factors (2026-12-27), open in wider settings. Check the open-subgroup irreducibility requirement and the lifted factor set before inducing back from a stabilizer.
