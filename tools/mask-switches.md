---
name: Controlling moving truncations by entrywise Gram jumps
does: Bound a triangular form with up to n individually chosen smooth annuli at each output by a square-root count loss.
use_when: Scale selection depends on the output and many matrix coordinates switch at unrelated times.
kind: multiscale
field: Harmonic analysis
status: proved
checked: CHECKED by Codex, rank regularization, placement of the two changing factors and rescaling
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-maximal-triangular-Hilbert-transform-at-the-symmetric-point-September-24-2026/paper.pdf §§5–6 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Annular-variation-of-the-triangular-Hilbert-transform-at-the-symmetric-point-October-5-2026/annular-variation.pdf §5
found: 2026-12-26
---

## Statement

**PROVED** For complex smooth compactly supported \(G_v\) on \(\mathbb R^2\), write
\[
 \Lambda_K=\int G_0(a,b)G_1(b,c)G_2(c,a)K_{a,b}(a+b+c)\,da\,db\,dc.
\]
Take \(k_s(t)=t g_s(t)/\sqrt{s}\) with Gaussian variance \(s\). On each cell of one finite rectangular grid in \((a,b)\), choose at most \(n\ge1\) disjoint open intervals \(0<\epsilon_j<R_j<\infty\) and complex \(|\beta_j|\le1\). For \(K=\sum_j\beta_j\int_{\epsilon_j^2}^{R_j^2}k_s*k_s*k_s\,ds/s\),
\[
 |\Lambda_K|\le C\sqrt n\prod_v\|G_v\|_3.
\]
The maximal paper handles a single interval. The variation paper proves this repeated version.

## Why it works

**CHECKED** On a fine grid use [star-heat](star-heat.md) between switches, multiplying edge zero entrywise by its active coefficient. The derivative of \(\operatorname{tr}(R^*R)^{3/2}\) along \(D\) is \(3\Re\langle R\sqrt{R^*R},D\rangle_{HS}\), by integrating first with \(\eta I\) inside the power, then passing to zero. The gradient entry apart from 3 is bounded by the row norm times the column norm of \(R\). This follows since the square-root column has squared norm \((R^*R)_{jj}\).

At each changed entry this gives its absolute change times a row and column norm. At least one norm uses only the changing edge. The two associated Gaussian weights on the center plane, after normalization by \(h^2\), make the first two centers independent normals. Average the other factors by Cauchy–Schwarz and dominate their squares by line maximal averages of squared unmasked entries. These have \(L^{3/2}\) bounds independent of the switch. Total variation per entry is at most \(2n|A_0(i,j)|\). For grid norms \(n_v=(h^2\sum|A_v|^3)^{1/3}\) the integrated cost is therefore
\[
 O\big(\sum n_v^3+n(n_0^3+n_0^2(n_1+n_2))\big).
\]
Use \(k_s/g_{1.1s}\) as bounded diagonal insertions in [triangle-hessian](triangle-hessian.md). For each star narrowing just its row variance to \(s\) identifies the insertion with \(\sqrt{s}\) times its score and costs at most \(1.1^{1/4}\) in the Hessian comparison. This cancels \(ds/s\). Normalize the norms to \(n^{-1/2},1,1\) and restore scale.

## Limits

**PROVED** For one interval the convolution integral equals a hard annular \(1/t\) kernel times \(-2/(3\sqrt{6\pi})\) plus a difference of endpoint errors bounded individually by \(Cr^{-1}(1+|t|/r)^{-2}\) at radius \(r\). Indeed \(k_1^{*3}=-g_3'''\). A pointwise maximal bound suffices for one pair. Summing these envelopes for many endpoints loses \(n\). See [rough-annuli](rough-annuli.md). I did not audit the passage to general measurable selections.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) · No direct use seen. Even square-root growth in the number of cutoff scales is too costly unless each boundary entry changes a bounded number of times.
