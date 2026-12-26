---
name: From formal transverse escape to a covering cycle family
does: All-order compact deformations along an open piece of a divisor give a family whose incidence covers the ambient space.
use_when: Formal liftings exist on neighborhoods shrinking with the order and there is no common analytic radius.
kind: local-to-global
field: Complex analytic geometry
status: proved
checked: CHECKED by Codex for gluing on fixed support, escape modulo the square and the proper incidence argument.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Log-abundance-for-compact-Kahler-spaces-under-logarithmic-Iitaka-subadditivity-October-6-2026/build/sections/07-signed-rigidity.tex#L947-L991 (All finite lifting orders) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Log-abundance-for-compact-Kahler-spaces-under-logarithmic-Iitaka-subadditivity-October-6-2026/build/sections/07-signed-rigidity.tex#L1292-L1458 (Escaping fibres) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Log-abundance-for-compact-Kahler-spaces-under-logarithmic-Iitaka-subadditivity-October-6-2026/build/sections/07-signed-rigidity.tex#L1459-L1535 (Compact incidence and Baire)
found: 2026-12-26
---

## Statement

**PROVED step, with the needed local data exposed.** Let \(X\) be an irreducible compact Kähler space of dimension \(n\), \(D\) a reduced divisor, \(D_i\) a prime component and \(0<d<n\). Suppose at every point of a nonempty relatively open part of \(D_i\) there are a Hausdorff complex space \(W\), a quasi-finite holomorphic map \(\pi:W\to X\), a Cartier divisor \(S\) with \(\pi^{-1}|D|=|S|\), and a compact Cohen–Macaulay pure \(d\)-dimensional subspace \(F\subset S\) mapping onto a set containing that point. Assume compatible proper flat embedded deformations of \(F\) in \(W\) over \(\mathbb C[s]/s^q\) for every \(q\ge1\). Modulo \(s^2\) the pullback of each local equation of \(S\) near \(F\) is \(s\) times a unit.

Then a compact irreducible component of the universal support over a component of the space of compact \(d\)-cycles evaluates onto \(X\). In particular, a positive-dimensional proper compact analytic subvariety passes through every point.

## Why it works

**PROVED.** One way to get the deformations is to lift a regular sequence cutting \(F\) in \(S\) and a conormal frame compatibly through all Cartier thickenings. The frame identifies successive layers with \(\mathcal O_S\), giving flatness before cutting. Lifted regular sequences preserve it. The ideals glue to the unit ideal on \(W\setminus F\) at each order even if the lift neighborhoods shrink.

**CITED.** The Douady space represents the embedded deformations and analytic Artin approximation gives a convergent arc matching the formal one modulo \(s^2\). **PROVED.** On the resulting flat family the local equation is \(s h\), with \(h\) a unit on the central fibre. Properness gives a common disk on which the moving fibres miss \(S\). Cohen–Macaulayness and flatness preserve purity after shrinking. The map to \(X\times\Delta\) is proper and quasi-finite, hence finite. Its image algebra is a submodule of the finite direct image, so is torsion-free over the disk and flat. The fundamental cycles are bounded on a smaller closed disk.

**CITED.** Compact Kähler cycle components are compact, and volume-bounded cycles have relatively compact closure. **PROVED.** Choose points on escaping integral components converging to the original point. Boundedness puts a subsequence in one cycle component and one full incidence component. The resulting closed irreducible evaluation image contains the limit and a point off \(D\). These countably many images cover the open piece of \(D_i\). Baire forces one to contain \(D_i\), and the additional point makes it all of \(X\) by dimension.

## Limits

**CHECKED.** Use the full incidence component for properness. Restriction to escaping parameters alone loses the boundary limits. An isolated first-order deformation is insufficient. For example the germ \(z^2=0\) admits \(z=s\bmod s^2\) but no such arc modulo \(s^3\). Approximation needs an actual compatible formal system. I did not reprove the localized Hodge-module argument supplying those lifts in the paper.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No use seen. Formal series in the coupling do not provide compact embedded deformations in a fixed finite-dimensional analytic germ.
- **ARGUED · Classification of simple compact Kähler manifolds (2026-12-26).** Test a proposed divisor ruling by lifting its normal frame through order three. A nonzero obstruction there defeats this escape argument. The source applies it after killing all orders.
