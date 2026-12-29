---
name: One forward matrix word for every invertible target
does: Generate all invertible maps of a fixed width with a common number of forward calls to any nonmonomial invertible matrix.
use_when: An inverse gate is unavailable or tensor layers need the same call slots, including for identity.
kind: algebraic
field: Linear circuits
status: proved
checked: CHECKED by Codex by isolating tangent directions using single-call extensions and checking the open-set product. The length bound is a hand refinement.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finite-tensor-savings-and-exact-Fourier-circuits-September-25-2026/main.pdf §2, positive generation.
found: 2026-12-26
---

## Statement

PROVED · Let \(A\in GL_q(\mathbb C)\) have more than one nonzero in some row. There is a fixed \(h>0\) such that every \(H\in GL_q(\mathbb C)\) is \(M_0 A M_1\cdots A M_h\) with \(h\) forward calls and invertible monomials \(M_j\). At any fixed width \(w\ge q\) the same conclusion holds with \(A\oplus I_{w-q}\), with a new length allowed. CHECKED · One can take \(h\le 2q(q-1)\) at width \(q\).

## Why it works

CHECKED · Let \(\mathfrak d\) be the diagonal space. If \(A\mathfrak d A^{-1}\subset\mathfrak d\), the coordinate rank-one idempotents would be permuted, making \(A\) monomial. For an off-diagonal entry of a conjugated diagonal, conjugation further by \(\operatorname{diag}(d_i)\) puts the distinct character \(d_i/d_j\) on that entry. Apply any functional annihilating all these conjugates. Laurent independence isolates the matrix unit. Permutations reach all off-diagonal units.

Thus the diagonal directions and those from prefixes \(PDA\) alone span the full matrix space. Starting with identity, keep the conjugated diagonals of every prefix used. At current prefix \(L\), the directions of \(L\) are already collected. If the span is proper, at least one \(LPDA\) enlarges it by conjugating the preceding spanning result by \(L\). Each extension uses just one call, so at most \(q^2-q\) suffice.

PROVED · Insert variable invertible diagonals at prefix boundaries. The differential at all ones, translated on the right by the inverse of the product, has precisely the indicated directions. Choose \(q^2\) independent scalar parameters. The polynomial map has algebraically independent outputs in characteristic zero. Its source variables and their inverses are algebraic over their field. Clearing finitely many denominators makes the Laurent coordinate ring finite integral over the localized output ring. Lying over gives an **actual** nonempty Zariski open \(O\) of values with admissible parameters. For every \(H\), irreducibility gives \(L\in O\cap H O^{-1}\), hence \(H=L L'\) with \(L'\in O\). Double the word.

## Limits

Inverses appear in the argument, never as calls. This needs an algebraically closed field for the open-image step as used here. Monomial \(A\) cannot work. The length bound gives no bound on the conditioning of coefficients.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. Free complex diagonal rescaling destroys positivity or unitary normalization. Test this before interpreting generation as a bound on physical transformations.
