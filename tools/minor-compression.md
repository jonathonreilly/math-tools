---
name: Compressing a separator by its vanishing multiplicity
does: Turn an ambient rank defect into a low-degree equation while retaining a chosen nonzero evaluation.
use_when: A large determinant vanishes to high order on bad parameters and must still separate one witness.
kind: algebraic
field: Incidence geometry
status: proved
checked: Codex checked the Frobenius quotient and specialization and derived a sharper degree by taking larger primes.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-higher-dimensional-Erdos-distinct-distances-conjecture-September-23-2026/paper.pdf (Polynomial interpolation, subsection on dividing degree by multiplicity) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-higher-dimensional-Erdos-distinct-distances-conjecture-September-23-2026/build/sections/polynomial.tex#L605-L722
found: 2026-12-28
---

## Statement

PROVED. Let \(n,r\ge1\) be integers, \(S\subset\mathbb C^n\) finite and \(f\) a polynomial of total degree at most \(E\), nonzero at \(x_*\), with Taylor order at least \(r\) at every \(z\in S\). There is a polynomial \(g\) vanishing on \(S\), nonzero at \(x_*\), of degree at most \((n+1)E/r\). In particular use a \(q\)-minor nonzero at \(x_*\) when a polynomial matrix has rank at most \(q-r\) throughout \(S\). Expanding columns about each point forces at least \(r\) nonconstant columns in each surviving term.

## Why it works

In an algebraically closed field of characteristic \(p\ge r\) take \(m=\lceil np/r\rceil\). Sort monomials by exponents modulo \(p\):
\[
 f^m=\sum_{0\le i_j<p}X^i h_i(X)^p,\qquad
 \deg h_i\le mE/p.
\]
Order \(mr\ge np\) forces membership in \(((X_1-z_1)^p,\ldots,(X_n-z_n)^p)\). Modulo this ideal each \(h_i^p\) is constant. The displayed monomials form a basis by triangular translation, so all \(h_i(z)=0\). At least one survives at \(x_*\).

CHECKED by hand, with a sharpening to \(\lfloor nE/r\rfloor\). If separation in this degree fails, evaluation at \(x_*\) is a linear combination of the other evaluations in that degree. Include these coefficients, the points, the coefficients of \(f\) and \(1/f(x_*)\) in a finitely generated integral ring over \(\mathbb Z\). Noether normalization over \(\mathbb Q\), clearing finitely many integer denominators, and lying over give specialization to algebraically closed fields for arbitrarily large primes. Failure and Taylor vanishing persist. Choose \(p\) so \(nE/r+E/p<\lfloor nE/r\rfloor+1\). The integer degree of the surviving \(h_i\) contradicts failure.

## Limits

The improvement is a local derivation, separate from the printed bound. The new equation may lose multiplicity and may vanish at other good points. The dimension factor can erase all benefit. No check of the paper's full sparse-cone geometry.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no use seen. Rank loss on a finite algebraic locus gives no probability bound for near singularity in a growing set of link variables.
- Kakeya sets over finite fields (2026-12-28) — ARGUED, applicable to separation of exceptional directions when the field is perfect and \(p\ge r\). Test whether subsequent steps require the lost derivatives.
