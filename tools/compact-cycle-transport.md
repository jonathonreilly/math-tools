---
name: Transport on nonproper families by compact cycles
does: Makes a fiberwise pullback constant when both cohomologies are trivialized by actual restriction maps.
use_when: A deformation compares two maps on noncompact fibers and no proper fibration theorem applies.
kind: comparison
field: Topology of moduli spaces
status: proved
checked: Reader checked compact support of the swept cycles and independence through the restriction pairing. The existence of restriction isomorphisms in the logarithmic family is a separate input.
source: §6, translation as monodromy https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/P-equals-W-in-composite-rank-for-fixed-determinant-September-24-2026/P-equals-W-in-composite-rank-for-fixed-determinant-September-24-2026.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/P-equals-W-in-composite-rank-for-fixed-determinant-September-24-2026/build/sections/06-translation.tex#L53-L120)
found: 2026-12-26
---

## Statement

PROVED · Let \(M,N\to I\) be smooth submersions over a connected real interval with finite-dimensional rational cohomology on each fiber. Let \(a:M\to A,\ b:N\to B\) be continuous maps whose fiber restrictions give isomorphisms \(\alpha_t:H^*(A;\mathbb Q)\to H^*(M_t;\mathbb Q)\) and \(\beta_t:H^*(B;\mathbb Q)\to H^*(N_t;\mathbb Q)\). For a continuous \(F:M\to N\) over \(I\),
\[
\alpha_t^{-1}F_t^*\beta_t
\]
is constant on \(I\).

## Why it works

CHECKED · Fix one degree and one time. Choose compact singular cycles representing a rational homology basis of the source fiber. A lift of the interval vector field need exist only near the finite union of their compact carriers, giving a common short flow time. Under \(a\) the swept chains show all pairings against a fixed cohomology basis are unchanged. The restriction isomorphism keeps the transported cycles a basis. Repeat the pairing calculation with \(bF\) to recover the whole matrix. Local constancy suffices on a connected interval.

PROVED · The source uses this to compare a modification of two eigenline lattices with endpoint transport around a loop of eigenvalues. It separately proves ordinary base change for that interpretation.

## Limits

ARGUED · Constant Betti numbers do not supply the required ambient classes. Fiberwise identifications made independently at each parameter could absorb arbitrary changes of basis. This argument controls ordinary cohomology, with no statement about proper supports.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no use for the trace. A fixed vector-space identification across couplings does not preserve the transfer matrix or energies.
- Wild P=W (2026-12-26) · ARGUED, untested for moduli with irregular poles. Check if classes from a common total space still restrict isomorphically at a resonant parameter.
