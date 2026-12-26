---
name: Radius preservation under adaptive projection selection
does: Bound mass after an exact Gaussian block by restoring the lost radius power on a common projected ellipsoid.
use_when: Many continuations compete using the same observations and small-ball bounds hold at every scale.
kind: local-to-global
field: Information theory
status: proved
checked: CHECKED here by deriving the radius, noise covariance and finite-choice costs. No audit of endpoint or cube-prior constants.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Memory-and-precision-in-noiseless-Gaussian-regression-September-27-2026/paper.pdf §§3–4 exact Gaussian projection and backward block bound, §7 selection
found: 2026-12-22
---

## Statement

PROVED · Let \(A\) be an \(m\times d\) iid standard normal matrix, \(1\le m\le d\), and \(p\ge2\) an integer. Let \(N\) finite positive Borel measures \(\mu_j\) in one ball \(B(z,r)\subset\mathbb R^d\), \(r>0\), satisfy \(\mu_j(B(x,t))\le Ht^\beta\) at every center and \(t>0\), with \(H>0,\ \beta>m+p-2\). Let \(g_j(A,y)\) be nonnegative Borel functions summing to at most 1. Set
\[
 J_i=1+\frac{3^i2^\beta m}{\beta-i-m},\qquad
 L=(2\pi)^{-m(p-1)/(2p)}\left(\prod_{i=0}^{p-2}J_i\right)^{1/p}.
\]
Combining the paper's bounds gives
\[
 \sum_j\int\mathbb E_A g_j(A,As)\,d\mu_j(s)
 \le N^{1/p} L H (v_m d^{m/2})^{1-1/p}r^\beta
\]
where \(v_m\) is unit ball volume. Measures and continuations are fixed before sampling. No density of \(\mu_j\) is needed.

PROVED · For other data, it suffices that the joint laws \(\eta_j\) live on a common domain \(D\) of reference measure \(\lambda(D)\le Vr^m\), and \(\int g\,d\eta_j\le LH r^{\beta-m(1-1/p)}(\int_Dg\,d\lambda)^{1-1/p}\) whenever \(0\le g\le1\). Replace \(v_md^{m/2}\) by \(V\).

## Why it works

PROVED · Smooth labels at scale \(\delta\) for analysis. Expand the joint density moment with respect to Gaussian matrix law times Lebesgue measure. For \(U=[s_2-s_1,\ldots,s_p-s_1]\), integrate the normal density of differences at zero. Its determinant is that of \(U^tU+\delta^2(I+\mathbf1\mathbf1^t)\), raised to power \(-m/2\). Dropping the noise increases the bound. Integrating inverse heights as in [affine heights](affine-heights.md) by layer cake gives \(J_i H r^{\beta-m}\) for each preceding affine dimension \(i\). Keep the first mass \(Hr^\beta\). Uniform \(L^p\) bounds pass to exact labels by duality on continuous compactly supported tests.

CHECKED · Two distinct differences share exactly the first noise of variance \(\delta^2\). Using independent differences would give the wrong determinant. The common section \(Az+A B(0,r)\) has volume \(v_m r^m\sqrt{\det AA^t}\), bounded in expectation by \(v_m r^m d^{m/2}\) using independent row norms. If \(b_j=\int_D g_j\,d\lambda\), then \(\sum b_j^{1-1/p}\le N^{1/p}\lambda(D)^{1-1/p}\). The two powers of \(r\) now sum to \(\beta\).

## Limits

The strict margin is needed for these integrals. Different observation domains can lose the entire selection gain. At \(\beta=(d-1)/2,\ m\le p=\lfloor(d-1)/8\rfloor\) in large dimension, the mass cost is \(e^{O(d)}N^{1/p}\). Taking the \(\beta\)-th root gives a bounded scale loss for \(\log N=O(d^2)\).

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No direct use for the Wilson seed. A common domain alone gives no small constant. A proposed chart selection on a seam would need the same reference measure for all charts and a moment strong enough to offset their count. Reject if the bound already grows exponentially in the number of seam links. Untested.
