---
name: Parity-preserving scattering on a punctured cube
does: Replaces each bit by many translated readings that preserve a parity identity while suppressing pair correlations.
use_when: A global parity constraint is compatible with low polynomial degree on small affine cubes.
kind: comparison
field: Fourier analysis and combinatorics
status: proved
checked: Reader checked the two dependence cases, binary degree calculation and repeated-variable caveat.
source: Cube lemma https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000185-minimum-bisection-no-ptas/tex/parity.tex#L93-L124 | Pair mixing and randomized assignment https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000185-minimum-bisection-no-ptas/tex/parity.tex#L126-L146
found: 2026-12-22
---

## Statement

PROVED · Let \(A\) be a finite binary vector space, \(L:\mathbb F_2^m\to A\) a random linear map with \(m\ge1\). For each nonzero \(\nu\), assume \(L\nu\) has the same law with all nontrivial character means bounded in modulus by \(\eta\). Take uniform base variables \(u_i\) with arbitrary joint law, independent of independent copies \(L_i\). Replace the bit at \(u_i\) by the parity over all \(u_i+L_i\nu,\ \nu\ne0\), counting occurrences. If each cube restriction of the bit function has degree \(<m\) over \(\mathbb F_2\), the bit is unchanged.

For any real centered \(s\) with \(\mathbb E s^2\le1\), the absolute expected product of readings of \(s\) at distinct positions is at most \(\eta\) within one cube and \(\eta^2\) between cubes.

## Why it works

CHECKED · Each monomial misses a coordinate, so the full cube sum vanishes in characteristic two. For the same cube the first translated point is uniform independently of \(L_i\), and the difference has the law of \(L_i(\nu+\nu')\). Thus the product average is \(\langle s,Ps\rangle\) for convolution by the step law. For different cubes it is \(\mathbb E[Ps(u_i)Ps(u_j)]\). Fourier diagonalization gives \(\|Ps\|_2\le\eta\), so Cauchy–Schwarz gives both bounds.

PROVED · In the note \(m=8\). A field-line polynomial of degree at most ten restricted via a binary linear parameter has binary degree at most three since each exponent up to ten has at most three binary ones and Frobenius powers are linear. Quadratic evaluation doubles this to six and the affine variation in its coefficients adds one. The resulting degree seven fits the cube.

## Limits

CHECKED · Pair mixing is compatible with exact parity of all the readings. It implies no joint independence. In the reverse argument assigning one random cube per variable reproduces independent cubes per occurrence only on equations with distinct variables. Charge repeated-variable equations separately.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, useful as a falsifier. On fair bits conditioned to have a prescribed global parity, every proper subcollection stays uniform. Any claim that pair cancellation alone removes a winding parity fails this test. No Wilson realization is asserted.
