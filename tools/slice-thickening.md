---
name: Transport from a thin slice through a product law
does: Turns entropy on an affine slice into a subambient quadratic coupling cost by adding independent noise only in missing directions.
use_when: An exact constraint makes relative entropy to a product law infinite but its codimension is small.
kind: comparison
field: Reflected diffusions
status: proved
checked: Codex checked the density, ball cost and clipping integral
source: https://hexagonmath.org/2612.05858v1 Proposition 6.2 and Chapter 18, pp. 70–73
found: 2026-12-22
---

## Statement

PROVED · Let \(P\) consist of nonnegative \(k\times k\) matrices with every row and column sum \(k\). Let \(\pi\) be uniform relative volume. If \(\nu_1,\nu_2\) on \(P\) have entries bounded by \(L=(\log k)^2\) almost surely and \(D(\nu_i\|\pi)\le Ck\log k\), their squared Wasserstein distance in Frobenius norm is \(O_C(k^{3/2}\log^{9/2} k)\) as \(k\to\infty\).

## Why it works

CHECKED · Put \(m=k^2,r=2k-1\), take the all-ones matrix \(J\), and let \(V\) be the zero-margin space. Project the product law \(Q\) of unit exponentials to \(V^\perp\). The density \(g\) is log concave by marginalization and has mean \(J\) and identity covariance. Jensen and Gaussian maximal entropy give
\(\log\operatorname{vol}P-m=\log g(J)\ge-(r/2)\log(2\pi e)\).
For \(Y\sim\nu_i\) add \(J/k\) and independent uniform noise on the radius \(1/k\) ball in \(V^\perp\) of volume \(b\). This keeps all entries nonnegative. Orthogonal coordinates give
\[
 D(\mathcal L(Z)\|Q)=D(\nu_i\|\pi)+m+k-\log\operatorname{vol}P-\log b=O_C(k\log k)
\]
since \(b\ge(2/(k\sqrt r))^r\).

Sequential maximal coupling, Pinsker and the entropy chain rule give expected coordinate mismatches at most \(\sqrt{mD/2}\). Clip the product sample at \(2L\). Cost per mismatch is at most \(4L^2\), and the squared clipping tail integrates to \(2me^{-2L}\). Triangle inequality through \(Q\) finishes.

## Limits

The intermediate law leaves the slice. The conclusion is a metric estimate, with no direct control of total variation. An extensive codimension or entropy can erase the saving. I did not replay the source's Lean project or the mixing limit.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Untested. Consider the few global constraints left after a gauge-invariant block reduction. Kill the idea if independent constraints remain extensive or the quadratic transport cost cannot be converted to an order-one trace defect. Linkwise Haar comparison alone has neither feature.
