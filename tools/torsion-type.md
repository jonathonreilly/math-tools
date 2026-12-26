---
name: Finite torsion determines nearby reduction type
does: Freeze semistable toric rank and the good-reduction Newton polygon in one neighborhood over one extension.
use_when: A local degeneration has the desired type and later specialization must move off that fiber.
kind: rigidity
field: Arithmetic geometry
status: proved
checked: CHECKED by reader the root-of-unity exclusion and coefficient bound. Reduction and weight theorems are cited.
source: §7 finite torsion and local constancy https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Modularity-of-elliptic-curves-over-imaginary-quadratic-fields-October-4-2026/paper.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Modularity-of-elliptic-curves-over-imaginary-quadratic-fields-October-4-2026/build/sections/local.tex#L10-L160
found: 2026-12-26
---

## Statement

PROVED · Let \(L_0\) be a finite extension of a \(p\)-adic field \(\mathbb Q_p\), \(X/L_0\) smooth, \(\mathcal A/X\) an abelian scheme of dimension \(g>0\) on fibers, \(x_0\in X(L_0)\). There are a finite \(L/L_0\) and an analytic neighborhood \(U\subset X(L_0)\) of \(x_0\) such that over \(L\) every fiber in \(U\) is semistable with the same toric rank \(r\). If \(r=0\), all have the same Newton polygon. In particular one can preserve ordinary, supersingular or totally toric type near a power of an elliptic curve after extension.

## Why it works

PROVED · Choose an odd prime \(d\ne p\). Make the central fiber semistable with rational \(d\)-torsion over \(L\). For every fixed \(j\), the torsor of frames of \(d^j\)-torsion is finite étale. Lift a frame over a finite Galois extension by the local inverse theorem. Uniqueness on disjoint neighborhoods of its conjugates keeps the same Galois action for nearby points. Shrink for one sufficiently large \(j\).

CHECKED · Inertia matrices on the \(d\)-adic Tate module are \(1+dB\). Thus their eigenvalues satisfy \(v_d(\lambda-1)\ge1\). CITED · Quasi-unipotence makes them roots of unity. A nontrivial root either has valuation of the difference zero or at most \(1/(d-1)<1\). Hence inertia is unipotent, giving semistability by Grothendieck's criterion.

CITED · For residue size \(Q\), the semistable filtration and Weil bounds give the integral characteristic polynomial of a lift of arithmetic Frobenius on the full Tate module, with absolute values \(Q,\sqrt Q,1\) of multiplicities \(r,2g-2r,r\). CHECKED · Bound coefficient \(i\) by \(\binom{2g}i Q^i\). Take \(d^j>2(1+Q)^{2g}\). Congruence of matrices up to conjugacy gives identical polynomials since each coefficient difference has smaller absolute value than the modulus. Read \(r\) from weights and, for good reduction, slopes from the roots with valuation normalized by \(v(Q)=1\).

## Limits

CHECKED · Choose the extension before the torsion precision. The neighborhood may depend on both. The proof needs integrality and a finite weight range. Equality of the polynomial alone does not recover the full representation. I did not verify the cited comparison theorems.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use seen. Transfer traces have no analogous discrete coefficient set with bounded height as the lattice is refined.
- The Fontaine–Mazur conjecture (2026-12-26) · ARGUED, untested for families already realized by abelian schemes. Check for one uniform semistable field and a finite list of Frobenius polynomials first.
