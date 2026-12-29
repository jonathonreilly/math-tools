---
name: Fourier extraction by independent squares on a subbox
does: Control adaptive face correlations by a single row Fourier maximum without multiplying by alphabet size.
use_when: Array values share all but two sets of rows and become functions of a sum of those two rows after conditioning.
kind: bound
field: Boolean analysis and approximation hardness
status: proved
checked: CHECKED by Codex by direct integration of the square, collision rate and projection count. Gaussian test budgets not independently checked.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Constant-factor-hardness-of-Min-UnCut-September-23-2026/paper.pdf §4, localization, coefficient transfer and independent squares.
found: 2026-12-26
---

## Statement

PROVED · Use \(Y=[\ell]^m,\ m,\ell\ge2\), distinct axes \(i,j\), and a finite binary vector space \(G\). Given a background, all \(B^i_y,B^j_y\) indexed by the respective faces are independent uniform in \(G\). Let
\(w_x=W_x(B^i_{x_{-i}}+B^j_{x_{-j}})\)
with background-measurable real \(W_x\), bounded in absolute value by \(A\), normalized \(L^2\) norm by \(H\), and every normalized Fourier coefficient by \(\epsilon\) in magnitude. Then
\[
 \mathbb E\sup_{|a_k|\le1}\left|\mathbb E_{x\in Y}w_x\prod_{k=1}^m a_k(x_{-k})\right|
 \le A(m/\ell)^{1/2^m}+\sqrt{H\epsilon}.
\]
Here \(a_k\) ranges over real functions of the indicated face and can be chosen after the full array is seen. Thus a correlation above the collision allowance forces a large slice coefficient.

## Why it works

CHECKED · Apply box Cauchy–Schwarz **pointwise** before taking expectation. The \(2^m\)-th power is bounded by the mean product over corners of a random box with two independent uniform samples on each axis. Coincidences cost at most \(m A^{2^m}/\ell\). Otherwise each fixed choice on the other axes gives four sums \(r_a+s_b\) from four independent rows. Averaging forces a single common character, so the square product has expectation \(\sum_\alpha\prod_{a,b}\widehat W_{ab}(\alpha)\), bounded by \(\epsilon^2 H^2\) using two suprema and Parseval. The \(2^{m-2}\) squares have disjoint rows. Take the root after averaging.

PROVED · To obtain this form, the source pairs equal odd frequencies by a simultaneous two-face translation symmetry and a row flip. Retain whole Fourier support masks and Gaussian Hermite indices. On random \(\ell\)-subsets of each axis from \([n]\), conditional on retaining \(x\), each extraneous row or point survives with probability at most \((\ell-1)/(n-1)\). Dropping terms with any such survivor costs at most that fraction times the maximum number of extraneous positions times the original squared energy by orthogonality. Condition outside the box.

For \(M\) independent rows and \(N\) independent standard Gaussians, any sum of complete exact row-mask and normalized Hermite projections of degree at most \(s\), selected independently of row and Gaussian values, increases the **mean** maximum absolute odd coefficient in a fixed row to at most \(4^M\binom{N+s}s\) times the original root mean square maximum. Odd means negative on translation by a specified nonzero element. Expand the \(2^M\) masks into at most \(2^M\) signed row averages each. Move the maximum inside each integral and use Cauchy–Schwarz on the Hermite factors. There is no frequency count.

## Limits

The projection cost grows rapidly with positions. The square variables have one relation, so treating the four sums as independent fails even for one common nonconstant character, where the product is one. Truncation or other preprocessing must preserve measurability with respect to the background.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, open only for an auxiliary center-sign expansion. First fix the noncentral links and test whether the remaining signs really have independent uniform row generators. A residual plaquette weight coupling distinct squares kills the factorization. Even perfect center cancellation leaves neutral modes.
