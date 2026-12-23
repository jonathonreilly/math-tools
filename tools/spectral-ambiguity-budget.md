---
name: Dirichlet eigenvalue budget for indistinguishable obstacles
does: Bound the size of an inverse image by the spectral cost of every split into alternatives.
use_when: A common wave vanishes on competing walls, exposing bounded regions with independent eigenfunctions.
kind: counting
field: Inverse scattering
status: proved
checked: Codex checked the disjoint-domain count, the unchanged-hull branch and the tree bound by hand
source: https://arxiv.org/abs/2612.35174 §8.1, Proposition 2, pp. 17–18
found: 2026-12-22
---

## Statement

PROVED. At one fixed wavenumber \(k>0\) and direction, take a finite nonempty set \(T\) of distinct planar sound-soft obstacles giving identical complex far fields for that unit plane wave, with outgoing Sommerfeld condition. Each is a finite union of bounded Jordan domains with pairwise disjoint closures and regular real-analytic boundaries. Let \(G_T\) be the unbounded component outside all closures, \(X_T=\operatorname{int}(\mathbb R^2\setminus G_T)\), \(Y_T=X_T\setminus\bigcap_{D\in T}\overline D\), and \(B_T\) the union of complete components common to all. For the Dirichlet Laplacian count \(N\) through \(k^2\), including multiplicity,
\[
 3\lceil\log_2 |T|\rceil\le N(Y_T)\le N(X_T)-N(B_T).
\]
Removing closed common parts makes the domain open.

## Why it works

Split by presence of a noncommon component with an exposed arc. To find one approach from infinity avoiding the common components and isolated intersections of distinct analytic boundaries. Removing it shrinks the filled hull. Whenever the hull shrinks for child \(S\), a component of \(G_S\cap X_T\) is lost from \(Y_T\). The common field of \(S\) has zero trace on its boundary by exterior agreement. Its real and imaginary parts are independent by continuation back to the incident wave. Truncating each toward zero gives compactly supported approximants, so both are Dirichlet modes. CITED simplicity of the first eigenvalue puts at least three eigenvalues at or below \(k^2\).

CHECKED. If the retaining child keeps the hull, a collar outside that component lies in the common exterior, isolating the component. The region just exposed by the deleting child lies inside the now common component and is lost also by the retaining child. Zero extension adds the counts for disjoint domains by min–max. Every root-to-leaf path therefore has at most \(\lfloor N(Y_T)/3\rfloor\) splits.

## Limits

The analytic-arc selection and independent complex phases matter. Real data alone do not supply the factor three. I did not independently certify the separate annular inverse and passive disk construction.

## Tried on

- ARGUED — Yang–Mills (2026-12-22), no direct use. Distinct boundary conditions do not supply disjoint nodal domains for one common eigenfunction.
- ARGUED — single-wave uniqueness for a connected analytic obstacle. Test whether every possible lost region would have simple spectrum at the prescribed energy. The count alone permits resonant regions.
