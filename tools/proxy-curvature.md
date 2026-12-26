---
name: Tree curvature with nonadditive proxy masses
does: Pay once for multiscale changes in slope and comparison gaps using only one-sided local mass errors.
use_when: Displacement nearly adds but the positive mass used to normalize it comes from approximate optimization.
kind: multiscale
field: Algorithms and analysis
status: proved
checked: CHECKED here by an independent supporting-line proof and Lean 4.37.1 kernel check of the stronger rational forest inequality in work/Curvature.lean. No running-time audit.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-Almost-Linear-Approximation-Scheme-for-Edit-Distance-September-24-2026/paper.pdf §6 Total curvature and comparison-band coverage
found: 2026-12-22
---

## Statement

PROVED · The following is the algebraic form of the paper's comparison-tree estimate. In a finite rooted tree give each vertex a mass \(m\ge0\) and displacement \(|z|\le m\), with \(E=z^2/m\) (zero at zero mass). At an internal vertex put \(W=\sum_i m_i,\ y=\sum_i z_i\) over children, assume \(m,W>0\), and suppose
\[
 |z-y|\le e\le m,\qquad m-W+G\le h,\qquad e,G,h\ge0 .
\]
For \(K=\sum_i E_i-y^2/W\) and total leaf mass \(T\), the paper gives
\[
 \sum_{\rm internal}(K+G)\le4T+3\sum e+4\sum h .
\]
Its \(G=W-Z\) is the excess over the cheapest admissible action \(Z\). Averaging the earlier parent updates before minimizing supplies the one-sided slack.

CHECKED · A stronger bound, even without \(e\le m\), is
\[
 \sum(K+G)+E_{\rm root}+2m_{\rm root}\le3T+2\sum(e+h).
\]

## Why it works

PROVED · \(K\) is the weighted variance \(\sum_{m_i>0}m_i(z_i/m_i-y/W)^2\). Thus every prefix discrepancy from slope \(y/W\) is at most \(\sqrt{KW}\). In the paper the surrogate prefix cost differs by at most \(G\) by splicing in the comparison suffix. Replacing \(W\) by \(Z\ge|y|,\ Z>0\) in the predictor therefore gives total error at most \(\sqrt{KW}+2G\).

CHECKED · Put \(u=z/m,\ v=y/W,\ R=W-m+h\ge G\). Completion of a square gives
\[
 E-y^2/W=2u(z-y)+u^2(W-m)-W(v-u)^2\le2e+R .
\]
Adding \(G\le R\) gives \(K+G\le\sum_i(E_i+2m_i)-(E+2m)+2(e+h)\). Telescope and use \(E\le m\) at leaves. This proof works over the reals. The [Lean proof](../work/openai/b15/Curvature.lean) checks the local and forest inequalities for rational data in slope coordinates, including zero-mass leaves. Kernel log. It does not formalize the path construction.

## Limits

No depth factor appears unless it enters through terminal mass or accumulated slack. Nonnegative curvature pays for bad nodes but misses a mode of constant slope. With additive masses and \(z=cm\) throughout the tree, \(K=0\) at every split even for \(c=1\).

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Worth trying for differences of signed boundary responses over nested physical scales. Need a nonextensive positive mass, a summable one-sided error, and a separate bound for the constant slope. Test first on a commuting flat background. The constant-slope example defeats any curvature-only proof of the Wilson bound. Open with a nonabelian input.
