---
name: Vanishing orders from shifted minors
does: Bound the first nonzero coefficient of an output of a rational shift system in every characteristic.
use_when: Formal differentiation loses powers in positive characteristic and a full fundamental matrix is regular at zero.
kind: algebraic
field: Difference equations
status: proved
checked: CHECKED by Codex — compared both minor ideals and derived a sharper bound by retaining the lower pivot orders.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-Matrix-Hitting-Points-in-Every-Positive-Characteristic-October-4-2026/uniform-matrix-hitting-points-positive-characteristic.pdf §4, order theorem and proof
found: 2026-12-26
---

## Statement

**PROVED.** Let \(K\) be a field, \(\tau\in K^\times\) of infinite order and \(\sigma f(z)=f(\tau z)\). Let \(H\in GL_m(K[[z]])\) solve \(\sigma H=(P/Q)H\), with a common scalar denominator \(Q(0)\ne0\) and polynomial \(Q,P_{ij}\) of degrees \(\le\nu\). For constant row \(u\) and column \(v\) over \(K\), suppose \(uHv\ne0\). If the components of \(uH\) span a \(k\)-dimensional space over \(K\), then
\[
 \operatorname{ord}_0(uHv)\le \nu\binom{k}{2}\le \nu\binom m2 .
\]

## Why it works

**CHECKED.** Echelon the series by their first nonzero coefficients, obtaining distinct orders \(c_1<\cdots<c_k\). A determinant of the first \(k\) shifts of this basis has order \(\sum c_i\) because after division by the column powers of \(z\) the leading determinant is Vandermonde in the distinct \(\tau^{c_i}\), times nonzero leading coefficients. Any other basis differs by a constant invertible matrix.

Stack rows \(R_0=u,\ R_{j+1}=\sigma(R_j)P/Q\) until row \(k-1\). Multiplication on the right by \(H\) gives precisely the shifted rows. Before multiplication every row \(j\) has unit denominator \(\prod_{h<j}Q(\tau^hz)\) and numerator degree at most \(j\nu\). Cauchy–Binet in both directions using \(H,H^{-1}\) preserves the minimum maximal-minor order. Thus \(\sum c_i\le\nu\binom k2\).

**CHECKED refinement.** Since \(c_i\ge i-1\), even \(c_k\le\nu\binom{k}{2}-\binom{k-1}{2}\) for \(k\ge2\). Cancellation cannot exceed \(c_k\).

## Limits

At a root of unity of order \(b\), \(H=I+z^{jb}E_{12}\) solves \(\sigma H=H\) for arbitrary \(j>0\). It contradicts the proposed bound without infinite order. A single regular vector solution does not supply the inverse used above.

## Tried on

- **ARGUED — SU(2) Wilson theory (2026-12-26), no direct use.** A formal expansion at each lattice size would need a common rational system of bounded complexity before this gives uniform jet detection. Even that would decide vanishing, not smallness at weak coupling.
- **ARGUED — Deterministic identity testing for general arithmetic circuits (2026-12-26), open.** Check whether sharing subexpressions still permits a polynomial system dimension. Repeated squaring already produces exponentially large orders in a naive power-series encoding.
