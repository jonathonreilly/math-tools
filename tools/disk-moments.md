---
name: Recovering a log potential despite missing disks
does: Turns local cancellations of signed curvature into a global identity with an explicit finite-dimensional exceptional term.
use_when: A log determinant is known through zero counts or Euler characteristics except at some singular parameters.
kind: comparison
field: Potential theory
status: proved
checked: CHECKED by hand here via disk convolution, harmonic derivative bounds, the first surviving moment and the cutoff kernel. Disk cohomology inputs were not rebuilt.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Synthetic-arithmetic-cohomology-II-Comparison-to-Galois-cohomology-December-25-2026/build/main.tex#L39866-L40173 (§67, normalized potentials, moments and polar exceptions, local estimate L39250–39303)
found: 2026-12-27
---

## Statement

**PROVED.** Let \(W\in L^1_{\rm loc}(\mathbb C;\mathbb R)\), \(\nu=\Delta W/(2\pi)\) a signed Radon measure. Suppose \(\int_{|z|\le H}|W|\,dA=O((1+H)^m)\) and for some fixed \(0<\theta<1\)
\[
 A_H=H^{-2}\int_{|z-H|<\theta H}|W(z)|\,dA=o(1).
\]
If every closed disk outside a compact \(K\) has zero signed mass then \(\nu\) is supported in \(K\), \(\nu(K)=0\) and \(W(z)=\int_K\log|z-a|\,d\nu(a)\) almost everywhere. For \(q\ge0\), \(A_H=o(H^{-q})\) iff \(\int a^j\,d\nu=0\) for \(0\le j\le\lfloor q\rfloor\). For \(s\) distinct exceptional points \(o(H^{1-s})\) suffices for equality to zero. For \(q=1\), three noncollinear points suffice too.

One may replace \(K\) in the disk test by a closed polar set \(E\) if \(W\) has finite approximate limits at every point of \(E\setminus K\), with \(K\subset E\) finite. Here polar means no compact subset supports a probability measure of finite energy for \(\log^+(1/|x-y|)\). An approximate limit ignores sets of area density zero.

## Why it works

**CHECKED.** Average a smooth test off the exceptional set against shrinking uniform disks, then use Fubini and uniform convergence. This detects signed measures. For compact support subtract the log potential. The difference is entire harmonic with polynomial integral growth, hence polynomial by interior derivative bounds. On the drifting disks its derivatives of positive order \(k\) at \(H\) are \(O(H^{-k}\log H)\). Its highest derivative forces constancy. The mean condition kills the coefficient of \(\log H\) and then the constant. In the exterior expand the potential as \(-\Re\sum_{j\ge1}M_j/(jz^j)\). Rescale \(z=Hw\). The first nonzero term has positive absolute mean on the disk in \(w\), even if its real part vanishes on the ray. Use Vandermonde or real affine independence for finite support.

**PROVED, polar step.** For \(\sigma=|\nu|\), polar support forces \(\int_0^1\sigma(B(x,t))dt/t=\infty\) almost everywhere for \(\sigma\), else restrict to a compact positive-measure subset with bounded integral. Differentiation of the sign gives the same divergence with definite sign for \(\nu\). But a finite approximate limit requires convergence of the local potential truncated at radius \(r\). Indeed after subtracting this truncated value on \(x+rw\), the local difference tends in disk \(L^1\) to \(\nu\{x\}\log|w|\). The kernel \(\log(|w-b|/\max(1,|b|))\) has bounded disk \(L^1\) norm and tends to zero there as \(|b|\to\infty\). Thus an approximate limit excludes an atom and forces the truncated constants to converge. This removes all curvature off \(K\).

**CITED / PROVED.** This analytic lemma needs no companion. In II §§60–66 the disk masses are alternating lengths of cohomology and exact fibers need an additional approximation theorem. Different disks may use different witnesses, always for the same \(W\).

## Limits

The function \(\log|1-a^2/z^2|\) with \(a\ne0\) has mean \(O(H^{-2})\) but masses \(1,1,-2\) at three collinear points. A signed mean alone loses angular information. An almost everywhere identity requires continuity or an identified approximate limit to give a specified point value. Multiplication by \(e^z\) changes a log modulus without changing any zeros.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), worth testing for a remainder.** Take \(W=16\log|Z_D(z)|-\log|Z_{2D}(z)|\) at common complex coupling. Bounded finite-lattice action makes each partition function entire. Its disk mass counts Fisher zeros with multiplicity. The volume term cancels, but individual zero counts need not. Check one disk around a zero of just one factor. Such a disk refutes exact cancellation, and a global zero identity plus the normalizations would force the entire defect to vanish. For the desired small inequality try bounding the uncancelled logarithmic integral instead. Large-right-disk normalization and cutoff-uniform control of near zeros are open.
