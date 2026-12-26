---
name: Rotational separation by reduction of shear powers
does: Bound the radius of a planar lattice disk by its period times a logarithm using finite cone monodromy.
use_when: Several rotated copies of one filled disk fit in an open set avoiding all translates in one period direction.
kind: rigidity
field: Planar topology and lattice models
status: proved
checked: Codex checked the shear modulus, prefix decomposition and additive radius estimate. The generic-contact and arc isotopy arguments were read but not independently reconstructed.
source: 237.09 six-rotation radius bound https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Polynomial-vacuum-representations-and-bridge-mass-for-honeycomb-walks-September-26-2026/build/sections/localization.tex#L107-L347
found: 2026-12-22
---

## Statement

**PROVED** Scale the honeycomb face-center lattice to \(\Lambda=\mathbb Z[e^{i\pi/3}]\). Let \(V\) be the open Jordan interior of a simple honeycomb polygon enclosing 0 and \(D\) its largest boundary radius. If an open \(U\) contains \(\omega^jV\) for all six powers of \(\omega=e^{i\pi/3}\) and \(U\cap(U+kp)=\varnothing\) for nonzero integers \(k\), real \(p\ge1\), then
\[
 D\le C p\log(D+2).
\]

## Why it works

**PROVED** Grow a generic path with polynomially many pieces inside \(V\) to radius \(D-O(1)\), simultaneously rotating its prefixes. At first contact with a translate in \(p\Lambda\), equivariance and a generic tip give components indexed by the cosets of \(l\Lambda\) for the contact displacement \(l\). Distinct components would carry transverse doubly infinite paths in bands and hence intersect. Thus \(l/p\) is a unit, forcing a forbidden horizontal contact.

Project to the triangular orbifold of orders \(6,3,2\), marking the regular endpoint as a fourth point. Loop erasure preserves terminal lift radius because coincident projections on the path differ only by rotations. Identify the four-marked sphere with a pillowcase. The doubled simple arc gives a primitive torus slope \(u\) of size polynomial in \(D+2\) by counting pieces. The paper compares the arc with that straight slope via the two lifted disk boundaries. Minimal intersections would give a flat quadrangulated torus with crossing straight families of equal slope.

**CHECKED** The Euclidean algorithm costs \(O(\log(|u|+2))\) shear **blocks** and quarter turns. A squared shear is one separating twist. The side containing the regular point contains one cone point, of order dividing six. Thus twelve shear units insert trivial physical monodromy, including after conjugation. For a reduced word \(g_1\cdots g_m\) take fixed representatives \(r_i\) of prefix classes modulo two with \(r_0=1\). Then \(r_{i-1}g_i r_i^{-1}\) are pure generators from a finite set. The residual representative acts first. A pure lift intertwines the order-six rotation with it or its inverse. Its linear action on periods is a similarity of determinant of modulus one, hence orthogonal. A cell bound \(Cp\) from bounded piece counts then adds only \(O(p)\) to the radius per block.

## Limits

The auxiliary slope is not the physical displacement. A bound on the derivative of the triangulation map could fail near a thin triangle. Only piece counts and triangle diameters are used. The six rotations and the cone orders are essential to this argument.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. A sheet in four dimensions does not supply this four-marked sphere or the planar crossing obstruction.
- Planar self-avoiding walk scaling limit (2026-12-22) — ARGUED, open. Test whether an analogous restriction survives on another lattice before using it to localize cylinder observables.
