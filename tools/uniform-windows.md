---
name: Consecutive uniform coordinates from a determinant bound
does: Certify exact uniformity of consecutive coordinates of a random signed cyclic convolution even when full surjectivity is unknown.
use_when: A structured linear image may be singular, but only a short consecutive window is observed.
kind: algebraic
field: Finite field probability
status: proved
checked: CHECKED by Codex using a generator of the image ideal instead of the dual annihilator. Numerical examples not replayed.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000013-pq-vrf/lean/Vrf/Math/Negacyclic/Proof/Window.lean#L21-L145 onto_of_free, annihilator, short | https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000013-pq-vrf/lean/Vrf/Math/Negacyclic/Statement.lean#L12-L39 Onto and Short
found: 2026-12-22
---

## Statement

**PROVED.** Let \(d\ge1\) be a power of two, \(q\) prime, \(0\le\kappa<d\). Fix one or more integer polynomials \(x_j\) of degree \(<d\). Suppose one nonzero entry \(x\) satisfies
\[
 \left(\sum_{i=0}^{d-1}x_i^2\right)^d < q^{2(\kappa+1)}
\]
where \(x_i\) here are its coefficients. Take independent uniform \(a_j\) in \(\mathbb F_q[X]/(X^d+1)\). Then every fixed cyclic window of at most \(d-\kappa\) coefficients of \(o+\sum a_j x_j\) is jointly uniform for each fixed offset \(o\).

## Why it works

The determinant of multiplication by \(x\) over the integers is nonzero since \(X^d+1\) is irreducible over the rationals (translate and use Eisenstein at 2). Its columns are signed rotations. Hadamard bounds its absolute value by \(\|x\|_2^d\). Nullity \(h\) modulo \(q\) implies divisibility by \(q^h\) by Smith form, so \(h\le\kappa\).

**CHECKED.** The image ideal over the field has monic generator \(g=\gcd(x,X^d+1)\) of degree \(h\). Since \(g(0)\ne0\), the first \(d-h\) coefficients of \(g u\), \(\deg u<d-h\), are a triangular invertible transform. Multiplication by the unit \(X\) gives any cyclic window up to signs. A uniform linear input has uniform image. Condition on the other entries and translate.

## Limits

Consecutive positions matter. For \(d=4,q=5,x=X^2+2\), the image consists of \((2a,2b,a,b)\) since \(X^4+1=(X^2+2)(X^2-2)\) modulo 5. The size condition holds at \(\kappa=2\), but coordinates zero and two are dependent. Different overlapping windows cannot be charged as independent events.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED.** No direct use. Wilson boundary data are neither independent uniform coefficients nor translated linear windows.
