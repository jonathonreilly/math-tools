---
name: Exchanging complete gauge orbits across a flat buffer
does: Transfers a two-sample coupling bound to the entire restriction and removes redundant frames from dependence tests.
use_when: Restrictions have disjoint vertex sets and their marginals and joint law are invariant under all local frame changes.
kind: comparison
field: Gauge theory and probability
status: proved
checked: CHECKED the Haar-kernel extension and its implication for swap affinity. The finite-group multiscale estimate is the paper's.
source: https://hexagonmath.org/2612.13213v1 · Rui Hao, Theorem 1.1, proof on pp. 5–6.
found: 2027-01-01
---

## Statement

**PROVED.** For a finite group on the four-torus of dyadic side $N$, give a plaquette of holonomy $g$ weight $e^{-tE(g)}$ with class function $E$ invariant under inversion, zero at identity and at least $\delta>0$ elsewhere. Take $A$ inside a vertex box of radius $R$ and $B$ wholly outside the box of radius $3R$, both endpoints in each case. For $N\ge16R$ and $R,t$ sufficiently large the total variation from independence is the same for edge restrictions and complete gauge orbits. It is at most $CR^4 e^{-ctR^{1/6}}$ with constants depending only on group size and $\delta$.

## Why it works

**PROVED.** Mark components from the union of defects in two samples. Outside a rare multiscale event, forest gauges make unmarked edges in the buffer identity. Swap each whole marked component touching $A$. Every affected plaquette swaps its two ordered holonomies in the aligned frames. Undo the gauges. The marks and the forest are recoverable, giving a measure-preserving involution.

**CHECKED.** On any disjoint vertex sets for a compact group, each pair of gauge transformations extends simultaneously. Averaging independently over Haar on the two vertex sets recovers the edge law from the orbit law. This is a pair of local channels, inverse in law to the orbit map. Thus both total variation from independence and two-copy swap affinity agree in the two representations.

## Limits

**CHECKED.** Keep all based transports modulo joint conjugation per component. Individual conjugacy classes discard relative directions. For the continuous Wilson action the infimum of the off-identity energy is zero, so the finite-group defect estimate is unavailable.

## Tried on

- Yang–Mills mass gap (2027-01-01) · **ARGUED · Open.** On exact straight products for two disjoint record patches, remove spanning trees and retain the relative orientations of the remaining loops. Test opposite handedness of a triple of SU(2) quaternion vectors. Any test using only their Gram matrix misses this distinction when they span three dimensions.
