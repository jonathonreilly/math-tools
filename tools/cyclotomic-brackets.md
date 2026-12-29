---
name: Two conjugate area brackets for periodic tilings
does: Forces a crystallographic tile rotation order in a periodic tiling even with unrelated edge subdivisions and mixed orders.
use_when: Local rotations preserve complete sides but do not act on the global vertex set.
kind: rigidity
field: Discrete geometry
status: proved
checked: Codex checked the simultaneous congruences, subdivision cancellation and period determinant by hand.
source: https://doi.org/10.5281/zenodo.25647659 §3, Lemmas 3–5 and Theorem 1, pp. 4–6.
found: 2026-12-26
---

## Statement

PROVED. A tiling of the Euclidean plane by simple polygons, invariant under a rank-two translation lattice with finitely many tile orbits, has a tile whose rotation group has order \(1,2,3,4\) or \(6\). Congruence and edge-to-edge matching are unnecessary.

## Why it works

PROVED. Assume all orders forbidden. Subdivide at all corners. Choose positive rational subedge lengths close to the originals, periodic and preserving equality of sums on rotation-related whole sides. These are finite rational linear constraints. Integrate the new lengths times the old unit directions into positions \(Z\). Rotational cancellation closes each face and planar cancellation closes every walk. Periods \(a,b\) stay real-linearly independent by continuity.

CHECKED. For the lcm \(M\) of orders choose \(k=5\) modulo the full 2-part and \(k=2\) modulo the odd part. If \(k\equiv1\bmod n\) then \(n\mid4\), and if \(-1\) then \(n\mid6\), for \(n\mid M\). Take a linear functional on the span of directions over \(\mathbb Q(\zeta_M)\) sending \(a\) to 1. Apply it to \(Z\) and conjugate by \(\zeta_M\mapsto\zeta_M^k\), obtaining \(\Psi\) with periods \(1,\beta\).

For \(H=Z,\bar Z\), sum \(\Psi_i H_{i+1}-\Psi_{i+1}H_i\) around a face. Subdividing a side adds zero since increments are rationally proportional. Rotation by \(\omega\) multiplies the bracket by \(\omega^{k\pm1}\ne1\), so both vanish. Summing over a period kills periodic parts by reversed edges, leaving twice the period determinant from the affine parts. Thus \(b/a=\beta=\bar b/\bar a\), impossible.

## Limits

Rational lengths construct a closed cochain only. One does not need a new embedded tiling. Finitely many orbits control both the linear system and the field. I did not audit the extension to curved boundaries.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. Plaquette holonomies have no common finite cyclotomic order.
- Danzer–Grünbaum–Shephard tiling question (2026-12-26) — PROVED for periodic polygons. ARGUED, open for general locally finite tilings. Test whether the conjugated increments have bounded boundary sums on expanding patches.
