---
name: Exterior powers for sums and intersections of socle quotients
does: Replaces a family of quotient fibres by one arrangement with explicit dimensions and a distributivity test.
use_when: Quotients range over lines in the socle of one finite plane algebra.
kind: algebraic
field: Algebraic geometry and representation theory
status: proved
checked: Codex — checked contraction, determinant divisibility, the beta integral and circuit obstruction
source: https://hexagonmath.org/2612.08321v1 §5, theorem on arrangements and proof, §9.4 determinant pairing
found: 2026-12-26
---

## Statement

PROVED. Let \(A=\mathbb C[x,y]/I\) have dimension \(n+1\), \(n\ge1\). At one support point take \(W\) the socle of the local factor (annihilator of its maximal ideal), viewed inside \(A\), \(m=\dim W\). For a line \(l\subset W\) form \(B=A/l\). In the dual of \(\mathbb C[x,y]^{\otimes n}\) let \(M_l\) be the span of polynomial multiples of
\[
 (f_1,\ldots,f_n)\longmapsto\det_B(\bar f_1,\ldots,\bar f_n)
\]
using any basis of \(B\). Multiplication on the dual means precomposing with multiplication in the tensor ring. For any nonempty set of lines spanning dimension \(d\),
\[
 \dim\bigcap_l M_l=n!/d,\qquad
 \dim\sum_l M_l=n!\sum_{i=1}^d1/i .
\]
The generated subspace lattice is distributive exactly for independent distinct lines.

## Why it works

PROVED with CITED geometric inputs. In a common ambient model all these spaces are \(\bigoplus_{p=0}^{m-1}\bigwedge^p(l^\perp)\otimes U_p\), where \(l^\perp\subset W^*\) and \(\dim U_p=n!/[m\binom{m-1}{p}]\). Splitting on the projective family and lifting its sections give simultaneity. The determinant description above follows because the Procesi fibre is the quotient by the radical of the multiplication pairing against that determinant. Dualizing identifies the fibre dual with the span of its multiples.

CHECKED. Intersection imposes contraction by the whole span, replacing \(l^\perp\) by its common intersection. The dimension sum reduces to \(n!\int_0^1(1-t)^{d-1}dt\) by the beta integral. Dually the common kernel is divisible by the wedge of a basis of the span. Thus even the sum is unchanged by taking a basis, where coordinate inclusion-exclusion gives the harmonic sum. The top exterior block reproduces the original lines up to determinant twist. A minimal dependence violates distributivity there.

## Limits

The geometry supplying this model is specific to the plane. I did not rebuild the completed bundle splitting, the cited corner dimensions or the general induction theorem.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No use seen. Dimension identities for a simultaneous exterior model do not control angles between physical subspaces.
