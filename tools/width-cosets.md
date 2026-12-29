---
name: Protecting Newton widths by distinct additive cosets
does: A monomial shift outside twice the projected lattice prevents cancellation at both ends of a twisted determinant.
use_when: The two terms are twisted norms and the weight may have irrational values.
kind: algebraic
field: Group rings
status: proved
checked: CHECKED by Codex by computing the two extreme faces in each sign
source: https://doi.org/10.5281/zenodo.25656483 UnitGen.pdf §3 Lemmas 3.1–3.2 pp. 3–4
found: 2026-12-26
---

## Statement

PROVED. In R[Z^n] over a commutative integral domain let σ be a lattice involution, φ an additive real functional invariant under σ, and y∈Z^n with φ(y) outside 2φ(Z^n). Write w for the range of φ on a nonzero polynomial's support. For g≠0 and arbitrary f,
\[
D=f\,\sigma(f)-X^y g\,\sigma(g)\ne0,\qquad w(D)\ge 2w(g).
\]
The inequality is strict if f≠0 and w(f)≥w(g). Also if h≠0 is associated to σ(h) and ψ+ψ∘σ=2cφ for another functional ψ, then w_ψ(h)≥|c|w(h).

## Why it works

CHECKED. Leading face polynomials multiply without vanishing in a Laurent domain. For either sign of φ the candidate maxima are twice a support maximum and twice another maximum shifted by ±φ(y). They cannot tie even if the value group is dense. Add the two maxima. Equality would force the shifted term to win both ends strictly. For the final comparison the support difference set is σ-stable, so apply the relation to a difference attaining w(h).

## Limits

Distinct cosets are an algebraic test. No metric separation is implied. If y=0 and f=g cancellation can be total. The full tree induction uses additional distortion and transversality hypotheses. The reported formalization was not replayed here.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. SU(2) tensor parity distinguishes channels but does not control the magnitude of any surviving coefficient. No pressure estimate seen.
- Kaplansky's unit conjecture, ARGUED. For a free product of involutions acting on a lattice kernel, test the square of each lift against twice the invariant weight group before attempting width growth. A lift with square in twice the lattice kills this specific test.
