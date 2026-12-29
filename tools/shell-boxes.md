---
name: Exclude real Gram boxes by matching short shells
does: Replaces a continuum of possible forms by a finite necessary assignment of vectors to spectral slots.
use_when: Short lengths are prescribed with multiplicities but some inner products may be arbitrary reals.
kind: computation-to-proof
field: Spectral geometry
status: proved
checked: CHECKED by Codex for the corner argument, interval matching and a dependence counterexample. The classification counts were not replayed.
source: https://doi.org/10.5281/zenodo.25652794 main PDF §§3–5 pp. 3–5, Lemmas 2–4, and §13 p. 22
found: 2026-12-26
---

## Statement

PROVED. Let \(G(u)\) be a real symmetric affine matrix on a bounded open box of parameters with positive definite values at every corner. Prescribe all squared lengths through \(L\) of the lattice with Gram \(G(u)\), counting nonzero vectors modulo sign. One may also restrict the census to a fixed subset, e.g. vectors with positive last coordinate. Enumerate through \(L\) at all corners and take the union of the resulting vector sets. Subtract the constant lengths of these vectors exactly once. Reject excesses. For each varying vector keep the **open** interval between its minimum and maximum corner lengths. If the remaining requested slots cannot be matched injectively to containing intervals then the box has no solution.

## Why it works

CHECKED. For each vector the length squared is affine in \(u\), hence a strictly positive convex average of all corner values in the interior. The corners are coercive, so their union of short-vector lists is finite. Even a varying vector at exactly \(L\) somewhere inside occurs strictly below \(L\) at some corner. Sort slots in increasing order and match to the available containing interval ending earliest. Exchange with a later assigned slot if necessary, since that later slot still fits the displaced interval. Repeated slots work unchanged.

PROVED application. Grow a basis by successive independent minima, first proving saturation or listing possible extra cosets. For integral shell data a test of length \(a\pm u_i\) with integral \(a\) either forces an integer value of \(u_i\) or lies strictly above the cutoff. Branch on these alternatives before the corner test. If the final supplied shell is incomplete, demand at least the supplied count there and exact counts below.

## Limits

A successful match is necessary only. For \(G(t)=\mathrm{diag}(2+t,5+t)\), \(0<t<1\), slots 2.2 and 5.8 through 6 match distinct intervals but require inconsistent \(t\). Singular corners, unscreened overlattices and box faces require separate treatment. The 71-eigenvalue conclusion depends on source computations.

## Tried on

- Yang–Mills (2026-12-26), ARGUED, no direct use. A parameter-dependent spectrum is generally not a labeled affine list. A crossing with a curved eigenvalue branch invalidates the corner argument.
- Inverse spectral problem for flat tori (2026-12-26), CITED, worked for the finite lists in the paper. An unresolved assignment calls for correlated constraints.
