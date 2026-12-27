---
name: Prepaying the remaining cost in a random sum
does: Turns an expected increment estimate with a fixed additive loss into a sharp square-root inequality on the mean increment.
use_when: The loss is paid per draw and the quantity on the unscaled sum has degree two.
kind: bound
field: Probability and arithmetic geometry
status: proved
checked: CHECKED by hand here using a deterministic recursion and Fatou. The restriction estimate used to obtain the recursion was not rederived.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/build/main.tex#L17257-L17319 (§26, convolution inequality proof)
found: 2026-12-27
---

## Statement

**PROVED in §26. CHECKED general form.** Let \(E\) be measurable, nonnegative, finite, lower semicontinuous and positively homogeneous of degree two on a convex cone in a normed space. Let \(X_j\) be cone-valued draws whose averages converge almost surely to a deterministic \(x\) in this cone. Fix \(h\) there. For every \(n\) put \(M_j=\mathbb E E(nh+\sum_{i=1}^j X_i)\), \(0\le j\le n\). Suppose these are finite and
\[
 M_{j+1}\le M_j+d+2b\sqrt{M_j}
\]
with \(d,b\ge0\) independent of \(n,j\). Then \(\sqrt{E(h+x)}\le\sqrt{E(h)}+b\). A conditional version at the current random state suffices by Jensen.

## Why it works

**CHECKED.** Set \(V_j=M_j+(n-j)d\). Then \(V_{j+1}\le V_j+2b\sqrt{V_j}\le(\sqrt{V_j}+b)^2\). Consequently \(\sqrt{M_n}/n\le\sqrt{E(h)+d/n}+b\). Apply lower semicontinuity and Fatou to the normalized draws. Estimating each square-root increment by \(b+\sqrt d\) instead would retain a spurious constant.

**PROVED.** The paper samples translates of one profile from the normalized reflected profile of another. After conversion to signal units their mean is convolution and \(b^2=E(A)E(B)\) for the two input energies. Taking \(h=0\) gives the multiplicative bound used by [common-triple](common-triple.md). The probabilistic step needs no other paper. Its geometric input is the preceding restriction inequality in §26, within the restriction theory built on the Dec 19 symmetric-powers paper.

## Limits

One can replace \(nd\) by the sum of deterministic nonnegative per-step charges if this is \(o(n^2)\). A cost proportional to the number of previous draws need not vanish. The mean must be obtained in a topology where lower semicontinuity holds.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), open.** For the variance of an average of translated insertions separate the diagonal variance \(d\) from the conditional cross term. Test a source with zero spatial mean and then one with a nonzero zero-momentum projection. A coherent cross cost persists. At fixed cutoff and volume, using all translations repeatedly cannot change the variance of the exact spatial mean. A useful application must improve \(b\) in physical units or feed a convolution comparison.
