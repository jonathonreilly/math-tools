---
name: Triangular convolution on the original coordinates
does: Compile an invertible triangular Toeplitz or Fourier matrix into a short word of disjoint two-coordinate maps.
use_when: Tensoring many local circuits would multiply even modest increases in width.
kind: construction
field: Exact Fourier transforms
status: proved
checked: CHECKED by Codex by deriving a linear-space variant. Lean checks the register identities and fit. Small finite-field checks include the Newton factorization.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-explicit-power-saving-for-the-exact-discrete-Fourier-transform-September-25-2026/main.pdf §3, Newton reduction, displacement and measured fit. Also https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finite-tensor-savings-and-exact-Fourier-circuits-September-25-2026/main.pdf §3.
found: 2026-12-26
---

## Statement

PROVED · For \(r\ge1\), over \(\mathbb C\), a lower triangular Toeplitz \(T_{ij}=h_{i-j}\) with \(h_0\ne0\) (negative indices give zero), or \(F_r(u)=(u^{ij})_{0\le i,j<r}\) for primitive \(u\) of order \(r\), admits \(O(1+\log^4r)\) layers on exactly \(r\) data coordinates. Layers are monomial (permutation and invertible diagonal) or disjoint shears. Polynomial local preparation in \(r\) uses the data of the matrix and power-of-two roots of orders \(\le8r\). The schedule can be independent of scalar zero tests.

CHECKED · The following change to the workspace argument gives \(O(1+\log^2r)\) layers in the same model. This is a hand derivation here. It is sufficient to use a constant number of chunks per half.

## Why it works

PROVED · For width \(n\) split after \(s=\lfloor n/2\rfloor\) coordinates. Apply the two smaller diagonal blocks in parallel. The remaining lower-left shear has matrix \(E=B T_s^{-1}\) where \(B\) is the original lower-left block. Compute \(g_j=[z^j]\left(\sum h_i z^i\right)^{-1}\) through index \(s\). In original indices \(i\ge s,\ j<s\),
\[
 E_{ij}=\sum_{k=j}^{s-1}h_{i-k}g_{k-j},\qquad E_{ij}-E_{i-1,j-1}=-h_{i-s}g_{s-j}
\]
for interior differences. On any consecutive \(a\times e\) chunk \(M\), the displacement \(M-J_a M J_e^\top\) for downshifts \(J\) is this outer product, extended to the boundary, plus corrections on the first row and column. Use zero at the corner in the second correction. CITED · The displacement reconstruction and geometric Vandermonde factorization are established techniques rederived in the papers.

CHECKED · Summing the shifted displacements telescopes. For each of the three outer products \(vw^\top\), the resulting map is a product of two convolutions
\[
 b_l=\sum_{j=l}^{e-1}w_{j-l}x_j\quad(0\le l<e),\qquad
 c_i=\sum_{l=0}^{e-1}v_{i-l}b_l\quad(0\le i<a).
\]
Reverse input and selected outputs for the first. The manuscript builds a circuit and measures its occupied gate count, fitting chunks of order \(n/\log n\). Instead take \(b=\lfloor n/11\rfloor\) for \(n\ge11\), \(a,e\le b\), and let \(L\) be the least power of two at least \(2b-1\).

**Linear-space implementation.** Each convolution is \(Q F_L^{-1} D F_L P\) for padding \(P\), selection \(Q\) and a possibly singular prepared diagonal \(D\). Borrow two disjoint length-\(L\) registers \(z,w\). Implement these additive updates separately.

1. Add \(F_LP x\) into \(z\) by inverse transform, coordinate additions, forward transform.
2. Add \(Dz\) into \(w\) by disjoint shears, even at zeros.
3. Add \(Q F_L^{-1}w\) into the target by inverse transform of \(w\), selected additions and restoration by \(F_L\).

Compose updates 1 and 2 by the [four-step identity](linear-replay.md), then compose their result with 3 by the same identity. Every additive update has an inverse by reversing its word. This yields a convolution shear restoring both scratch registers in \(O(1+\log L)\) layers by in-place radix-two butterflies. Use the identity once more for the two convolutions, with a live intermediate of length \(e\) and the same \(z,w\) reusable. The space including source and target is \(a+2e+2L\le11b\le n\). Other chunks can supply all these live values. The number of chunk pairs is bounded absolutely, so serial processing costs \(O(1+\log n)\) depth at a node. Halving with parallel children gives the claimed square logarithm. Below 11 update rows from last to first.

For the Fourier case define \(H_j=\prod_{s=1}^j(1-u^s)\) and \(N_{ik}=H_i(-1)^ku^{k(k-1)/2}/H_{i-k}\) for \(i\ge k\), zero otherwise. The Newton monic basis gives \(N=F_rP_0\) with \(P_0\) unit upper triangular. Symmetry makes \(P_0^\top N\) diagonal with entries \(N_{ii}\). Hence \(F_r=N\operatorname{diag}(N_{ii})^{-1}N^\top\). Only \(H_j\) for \(j<r\) are divided out. For a common kernel use the shear conversion in [sector packing](sector-address.md).

## Limits

Depth counts layers on variable data. Fixed scalars and schedules still need preparation. No norm or precision bound follows. Replay.lean checks the composition, conjugation and fit, without the transform analysis. The separate work/replay.py test over \(\mathbb F_{257}\) compared 24 triangular examples of widths 11–96 and Fourier widths 16, 32, 64 with direct sums. It initially missed \(g_s\) at a boundary. After extending the sequence all passed. This checks the local identities only.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. A discretized commuting convolution may have this form. A gain in exact arithmetic depth says nothing about the residual nonabelian tail.
- Exact Fourier complexity (2026-12-26) · CHECKED, hand consequence. Substituting the shorter words into the explicit synchronization proof changes \((\log\log n)^{4-\theta}\) to \((\log\log n)^{2-\theta}\) at the same tensor exponent. No priority claim.
