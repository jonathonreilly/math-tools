---
name: Forcing scalar kernel coefficients by a moving column
does: Bound a determinant span from below by using its multiplicative stabilizer to eliminate unexpected kernel vectors.
use_when: Many coupled determinants live in a product algebra and projected columns span in every coordinate.
kind: algebraic
field: Representable matroids and additive combinatorics
status: proved
checked: CHECKED by Codex by reconstructing genericity, the pencil argument and period preservation
source: https://doi.org/10.5281/zenodo.25656108 Lemma 2 and Theorem 1, §§1–4 pp. 1–4
found: 2026-12-26
---

## Statement

PROVED. Let K be a field, A=K^m with coordinatewise multiplication, m,r≥1, V a K-subspace of A^r projecting onto K^r in each coordinate. Let D be the K-span of determinants over A of r columns of V. If {a∈A : aD⊆D}=K·1, then dim D≥dim V−r+1.

For a finite rank-r representable matroid with nonempty finite lists W_e in an abelian group, let S consist of all sums picking one weight per element of a basis, H its translation stabilizer and E_Q the elements whose list meets coset Q of H. Then
\[
 |S|\ge |H|\left(1-r+\sum_Q r(E_Q)\right).
\]
In positive characteristic p assume the differences of nonloop labels modulo H generate a group without p-torsion. In characteristic zero no additional condition is needed.

## Why it works

CHECKED. Extend scalars to an infinite algebraically closed field. The stabilizer is the kernel of linear equations and base changes. A nonscalar stabilizer contains a nonconstant zero-one idempotent by polynomial interpolation. Choose r−1 columns independent at every coordinate and with last-column image U=L(V) such that eU is not contained in D for any nonconstant zero-one e. Each condition is nonempty Zariski open by surjectivity or the definition of D, and there are finitely many. Maximize rank there. The stabilizer of U is scalar.

For z∈ker L write z=Σ a_i u_i coordinatewise. Perturb u_i by t w, w∈V. The pencil L+tB has no larger generic rank, so Bz∈U. Otherwise independent image columns together with Bz remain independent at generic t, yet Bz=(L+tB)(z/t). Alternation gives Bz=−a_i L(w), forcing a_i scalar. Rank-nullity finishes (r=1 is immediate).

Quotient by H, translate labels by one common label, and make parallel copies per choice. Reduce the free part of the generated group modulo a sufficiently large integer prime to the characteristic, injectively on labels, sums T and T+(T−T). This preserves aperiodicity since any period is a difference. Over the resulting split group algebra multiply representing columns by their group symbols. V has dimension equal to the sum of fibre ranks, D has basis the symbols of T, and every stabilizing coefficient translates T into itself. Apply the lemma. Rank zero gives S={0}.

## Limits

The argument uses a split reduced algebra. Torsion in the characteristic can create nilpotents. For nonrepresentable matroids the column perturbation is unavailable.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No use seen. A lower bound on the dimension of a span gives no lower bound on singular values.
- General Schrijver–Seymour conjecture, ARGUED. Look for a basis-exchange analogue of the pencil implication. A proposed exchange must control all coefficients simultaneously, including on nonrepresentable minors.
