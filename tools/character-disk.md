---
name: Character convolution on a tiled disk
does: Computes the exact coefficient of an unbranched disk including all interior color sums.
use_when: A proposed character bound takes one dimension penalty for every shared link.
kind: algebraic
field: Representation theory
status: proved
checked: Codex derived the gluing factor and independently evaluated three fundamental disks with integer quaternion cubature.
source: https://github.com/JesseBrown1980/yang-mills-4-dimensional-continum-proof/blob/8c5786057c3ba0b20e68865172a7de3d2a390091/docs/certificate-atlas/NOTE-YM4-SHARP-R111-20261225.md B3 and Review 112 §5 for the disputed input, coverage/su2-lattice-2026-12-notes.md §14 for correction
found: 2027-01-01
---

## Statement

CHECKED correction. For a finite regular cellulation of an oriented disk with one boundary loop, let each of its $A$ faces have the same ordinary character $\chi$ of an irreducible unitary representation of dimension $d$ of a compact group. Orient faces coherently, keep boundary links fixed and integrate all independent interior links with Haar probability. Then
\[
 \int\prod_p\chi(U_p)\,dU_{\mathrm{int}}=d^{1-A}\chi(U_{\partial}).
\]
In normalized characters $\chi/d$ on both sides the multiplier is $d^{2-2A}$. Multiply by all input coefficients.

## Why it works

For each interior link the two matrix elements traverse it in opposite directions. Schur orthogonality gives $1/d$ and identifies the two pairs of indices at the ends. Every interior vertex leaves one freely summed color. The boundary indices concatenate to the single trace. With $I$ interior edges and $J$ interior vertices Euler gives $J-I=1-A$.

## Limits

There must be just two incident faces at each internal edge. A branched complex needs intertwiners and a separate bound. The formula does not estimate a polymer remainder. All coefficients are unchanged for one-dimensional representations.

## Tried on

- Reviews 111–112 (2027-01-01), FAILED under ordinary-character normalization. A $3\times3$ square has twelve interior edges and four interior vertices. The power is $-8$. With $d=2$ and identity boundary, work/exact.py (work file, not in this library) returns $1/128$ by integrating every homogeneous quadratic on $S^3$ with equal weights at the four positive basis quaternions. The edge-only expression would return $1/2048$.
