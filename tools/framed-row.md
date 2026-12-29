---
name: Recovering a pencil from one framed adjugate row
does: Embed the geometric fibers of a spectral-curve map into a space of finite subschemes for a dimension bound.
use_when: An isospectral matrix family has a fixed simple boundary fiber that removes change-of-basis ambiguity.
kind: rigidity
field: Algebraic geometry
status: proved
checked: CHECKED by Codex by reconstructing the common frame and the length. No scheme-level inverse claimed.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-cubic-lower-bound-for-border-determinantal-complexity-of-the-permanent-September-24-2026/A-cubic-lower-bound-for-border-determinantal-complexity-of-the-permanent-September-24-2026.pdf §6, row subscheme and matrix fiber.
found: 2026-12-26
---

## Statement

PROVED · Over \(\overline{\mathbb F}_2\), fix \(k\ge2\) and a diagonal \(D\) with distinct entries. Fix an embedded curve \(C=V(\det(sI+tD+uX))\) in the image as \(X\) varies. On \(C\) let \(Z'_X\) be cut out by the entries of \((1,\ldots,1)\operatorname{adj}(sI+tD+uX)\). Its length is \(N=k(k-1)/2\) and equality of these subschemes on the fixed curve implies equality of the matrices. Every fiber of the curve map has dimension at most \(N\).

## Why it works

CHECKED · Push \(\mathcal O_C(k-1)\) to the \([t:u]\)-line. Monicity gives the bundle \(E=\bigoplus_{j=0}^{k-1}\mathcal O(k-1-j)\). At \([1:0]\) the row entries are the \(k\) complementary products of the distinct linear factors. Evaluation at their missing roots gives an invertible diagonal matrix independent of \(X\). The row therefore defines an injection \(\rho_X:\mathcal O^k\to E\) with torsion cokernel of length \(\deg E=N\). Its image is the twisted ideal after pushforward since \(s\rho_X=-\rho_X(1)(tD+uX)\). Equal ideals give equal images, hence a constant basis change. The fixed fiber makes this change the identity. Subtract the two multiplication formulas and cancel the injection and \(u\).

PROVED · Incidence of row vanishing on a length-\(N\) subscheme is closed and forces equality by length. Projecting to the Hilbert scheme has zero-dimensional fibers. For a reduced plane curve the latter scheme has dimension at most \(N\). At a fixed point of length \(l\), frame the quotient using two commuting nilpotents and a cyclic vector. For a fixed first Jordan type with centralizer dimension \(c\), the orbit costs \(l^2-c\), the second nilpotent at most \(c-1\) since the identity is excluded, and the vector \(l\). Remove \(l^2\) frame parameters, then allow one parameter per support point.

## Limits

Distinct embedded curves or an unspecified frame lose the uniqueness argument. This complements the library's cyclic-ideal entry, which recovers a local ideal and its invariance under rank-one changes. Here it is the fixed boundary basis and the fixed curve together that recover a matrix. The full adjugate scheme has a different length.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. A trace has no row frame. Already a conjugate pair of finite transfer matrices has identical trace data. Check for an actual distinguished cyclic frame before attempting recovery.
