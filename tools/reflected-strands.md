---
name: Closing a prescribed crossing pattern by alternating reflections
does: Transfer a tail for a polygon count on a cylinder to many disjoint crossings of an open slab.
use_when: The partition bound is available only for closed objects and all open copies have the same boundary matching.
kind: comparison
field: Planar lattice models
status: proved
checked: Codex checked matching cancellation, label recovery and entropy versus the quadratic tail. The all-fugacity cylinder bound was not independently established.
source: 237.04 many crossings and repeated visits https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Mass-and-covering-exponents-for-fixed-length-honeycomb-walks-September-26-2026/build/sections/07_slow.tex#L930-L1063 · 237.04 cylinder input from 237.03 https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Mass-and-covering-exponents-for-fixed-length-honeycomb-walks-September-26-2026/build/sections/01_inputs.tex#L180-L203
found: 2026-12-22
---

## Statement

**PROVED** On the honeycomb dual of the unit triangular tiling, take ordered tuples of \(a\) mutually avoiding paths crossing \(j\ge1\) horizontal bands inside a common slab of width \(Dj\), \(D\) fixed. Paths start and end at distinct prescribed edge midpoints on each boundary, meet neither boundary otherwise, are self-avoiding and have prescribed matching. Let \(M\) be their total product weight with \((2+\sqrt2)^{-1/2}\) per visited vertex. Then
\[
 M\le\exp\{C_D\log(2+j)-c_Da^2/\log(2+j)\}.
\]
**CITED** The needed input from 237.03 is that the mass \(w_N(a)\) of unordered families of \(a\) disjoint polygons separating the markers of the balanced physical cylinder with \(N\) even bands is \(\le\exp(C\log N-ca^2/\log N)\) uniformly in every count \(a\) for all large \(N\). There is no extra loop weight. It suffices that \(\sum_a w_N(a)(2\cosh v)^a\le e^{C(1+v^2)\log N}\) for every \(v\ge0\).

## Why it works

**CHECKED** Choose a fixed integer \(b\) large enough to fit the slab strictly between marker abscissas separated by \(bj/2\). The half-period displacements are \(bj(\pm1/2,\sqrt3/2)\). Stack \(2b\) independently chosen tuples, reflecting every second strip vertically and reversing its paths. Each pair has matching \(\pi^{-1}\pi\), hence vertical identification creates exactly \(a\) loops, each winding once. Fixed cuts and ports recover all labels and reflections even from an unoriented family. With no boundary vertex weights, \(M^{2b}\le w_{2bj}(a)\). Small \(j\) has bounded port count. For the generating bound use \(2\cosh v\ge e^v\) and \(v=a/(2C\log N)\).

**PROVED** For repeated returns to a ball, form batches ending at a larger hexagon's boundary. Select \(a\) batches reaching one face and take their last crossings from an inner parallel line. Endpoint labels, order and unrestricted pieces in a box of size \(H\) cost \(e^{O((a+1)\log H)}\) under a polynomial bound on total rooted weight. For \(j\lesssim H,\ a=\lceil H^\xi\rceil,\ \xi>0\), the quadratic saving dominates.

## Limits

A common matching is essential for this loop count. A bound for a fixed fugacity range may only give a linear count penalty. Signed weights do not allow restriction to this image. A growing aspect ratio can lose the saving through the root \(1/(2b)\).

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested. Try gluing fixed boundary representation data to the reflected adjoint. First check whether the resulting weight is positive for each retained class and the conserved flux counts distinct excitations after fusion. An SU(2) singlet in a product of two equal spins already defeats naïve strand counting. A norm-square identity alone supplies no count tail.
- Planar self-avoiding walk scaling limit (2026-12-22) — ARGUED, open. Multi-crossing bounds are natural inputs for tightness. The estimate with a growing number of strands does not by itself give fixed-arm annulus exponents.
