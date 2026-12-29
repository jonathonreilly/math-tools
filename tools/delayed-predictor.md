---
name: Delayed residual estimate with a private coordinate
does: Bound the square sum of smooth local moments left after fitting a fixed predictor together with arbitrary inherited columns.
use_when: Small mean residuals per cell would accumulate over a long filtration and no rate of convergence of the fits is known.
kind: multiscale
field: Time-frequency analysis
status: proved
checked: CHECKED by Codex, single predictor specialization, telescoping identity, offset sum and lack of a completeness requirement
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-L3-bound-for-the-trilinear-Hilbert-transform-October-5-2026/paper.pdf §5, delayed replacement proof, display (7) and the preceding single-row argument
found: 2026-12-26
---

## Statement

**PROVED** The following is the mean-zero single-predictor part of the proof. On a dyadic interval \(J\) work in \(L^2(J;\mathbb C\oplus\ell^2(V))\). On each depth-\(h\) cell project onto a finite constant-coefficient span of columns restricted to that cell, with every child inheriting its parent's columns. Let \(P_h\) be the direct sum. Always include \((\bar\psi,\sqrt\epsilon e_p)\) with fixed \(|\psi|\le1,\ 0<\epsilon\le1\). All other columns have zero \(p\)-coordinate. Allow any further square-integrable columns under these rules. Take \(F=(f,0), f\in L^2(J)\).

For each dyadic \(I\subset J\) of depth \(s\), choose a mean-zero bump on it with \(\|\omega_I\|_\infty\le |I|^{-1/2}\) and Lipschitz constant at most \(|I|^{-3/2}\) on \(I\). Set \(D_h=(f-(P_hF)_0)\psi\), with subscript 0 the physical component. For integers \(K\ge0\),
\[
 \left(\sum_I\left|\int_I D_{s+K}\omega_I\right|^2\right)^{1/2}
 \lesssim (2^{-K}+K\sqrt\epsilon)\|f\|_2 .
\]

## Why it works

**CHECKED** For dyadic averaging \(E_h\) put \(\mu_h=E_hD_h\). Orthogonality forces \(\mu_h=\sqrt\epsilon(P_hF)_p\), constant on each cell. For \(H=s+K\) the moment equals the sum of
\[
 \int_I(\mu_H-\mu_s)\omega_I,\quad
 \sum_{h\ge H}\int_I(D_h-D_{h+1})(\omega_I-E_h\omega_I),\quad
 \sum_{h\ge H}\int_I(\mu_{h+1}-\mu_h)(E_{h+1}-E_h)\omega_I .
\]
Indeed telescope \(\int_I D_h(\omega_I-E_h\omega_I)\). Its terminal value tends to zero by bounded residual norm and shrinking oscillation. In the first term expand the \(K\) private increments. For each offset \(h-s\), disjoint cells and orthogonality of the differences \(P_{h+1}-P_h\) over \(h\) cost at most \(\|f\|_2\) before the factor \(\sqrt\epsilon\). In both tails the bump contributes \(O(2^{s-h})\) in local \(L^2\). Sum the offsets by the triangle inequality.

## Limits

**CHECKED** No approximation of \(F\) by the union of the spans is needed. One can continue a finite tree by inheritance. Without mean zero even a constant residual can contribute a fixed amount per level. If another column shares the private coordinate the identity need not hold. The full two-input estimate also needs a Bessel estimate on the partner rows.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) · No direct use yet. A dyadic encoding of a loop variable would need summably regular, centered tests in that encoding. A persistent conditional mean kills the estimate and the positive purity remainder is precisely a quantity that can have such a mean.
