---
name: "Dominance from one free root and transitivity"
does: "Force a strict codimension drop in a nested sequence of polynomial families unless the larger family is already dense."
use_when: "Direct sums add one arbitrary eigenvalue and the other eigenvalues form a single generic orbit."
kind: algebraic
field: "Profinite groups and algebraic geometry"
status: proved
checked: "CHECKED by Codex. Rebuilt the dimension and minimal-dependence argument. Checked the forced-root exception."
source: "https://hexagonmath.org/2612.07426v1 §7, monotonicity lemma and defect-drop proposition"
found: 2026-12-28
---

## Statement

**PROVED** in the paper's completion families. Let \(k\) be algebraically closed. In the varieties of monic polynomials with nonzero constant term let \(X_m,X_{m+1}\) be nonempty closed irreducible subvarieties in degrees \(m,m+1\). Assume \(Q\in X_m,\ c\in k^\times\) implies \((Z-c)Q\in X_{m+1}\), and the generic polynomial of \(X_{m+1}\) is separable and irreducible over \(k(X_{m+1})\). Then
\[
 (m+1)-\dim X_{m+1}\le m-\dim X_m,
\]
with equality only when the larger codimension is zero.

## Why it works

**CHECKED.** Marking a root is a finite map because the root is integral over the coefficients, its inverse is available by the unit constant term, and division recovers the remaining coefficients. Thus the image of \(X_m\times\mathbb G_m\) is closed of dimension \(\dim X_m+1\). Equality makes that image all of \(X_{m+1}\). Over the induced finite extension of function fields one root \(c\) is transcendental over the other roots, which are algebraic over \(k(X_m)\). Galois transitivity over \(k(X_{m+1})\) gives this property for each root. Any minimal dependence violates it. The elementary symmetric functions therefore have transcendence degree \(m+1\).

## Limits

Remove forced roots first. Polynomials constrained to contain 1 in every degree have constant positive codimension and admit a free root, but the generic polynomial splits. In the paper the moving-root irreducibility requires a separate incidence calculation. I did not verify all its exceptional loci.

## Tried on

- **Yang–Mills (2026-12-28)** **ARGUED.** No direct use. Transfer positivity and the size of the spectral edge are order properties. Zariski density gives no exclusion interval.
