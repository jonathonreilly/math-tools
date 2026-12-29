---
name: Inverse-area test for compact superlevels
does: Turn a weighted rebasement identity into almost sure compactness of potential superlevels for almost every target.
use_when: A critical-point count on a half-plane could lose points at either end.
kind: bound
field: Geometric function theory
status: proved
checked: CHECKED by Codex, inversion powers, slice integration by parts and the summability threshold
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Brennans-conjecture-and-sharp-inverse-square-integral-means-September-24-2026/paper.pdf §4 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-strict-inverse-first-power-bound-for-univalent-functions-September-24-2026/paper.pdf §4
found: 2026-12-26
---

## Statement

**PROVED** Let \(F\) be a random injective holomorphic map on the upper half-plane with \(F(i)=0,F'(i)=1\). For every \(z=x+iy\) and nonnegative Borel test \(H\), assume the law of [affine-eigenlaw](affine-eigenlaw.md),
\[
 E\!\left[|F'(z)|^{-p}H\!\left(w\mapsto\frac{F(x+yw)-F(z)}{yF'(z)}\right)\right]=y^{-b}E H(F).
\]
Use \(p=2,b>1\) or \(p=1,1/4\le b\le1\). Write \(m=p+2,\ k=1+(b-1)/m,\ S=\{|(z-i)/(z+i)|\ge1/2\}\) in the upper half-plane. Then
\[
 E\int_S y^{b+m-3}|F(z)|^{-m}\,dA<\infty.
\]
Almost surely, for planar almost every \(\xi\), all positive closed superlevels of \(V_\xi=y^k/|F-\xi|\) are compact, with a pole counted as \(+\infty\).

## Why it works

**CHECKED** Put \(z^\#=(-x+i)/y\). The rebased map there equals \(-F(z)/(yF'(z))\). Testing by the inverse \(m\)-th power at this point leaves precisely \(|F'|^2|F|^{-m}\) on the left and \(y^{-b-m}E|F(z^\#)|^{-m}\) after taking expectations on the right. Integrate on \(S\). Injectivity and the CITED quarter theorem bound the image integral away from zero. Inversion preserves \(S\) and costs three powers of height. On \(B(z,y/2)\) the submean estimate then bounds \(V_0^m\) by a constant times the local integral above since \(mk=b+m-1\). This tends to zero at infinity.

For a smooth compactly supported cutoff \(\psi\ge1_K\), let \(H(s)=\int\psi(F(x+is))dx\). Preimage heights of its support are bounded by some \(Y\), and the preimage above any positive height is compact. Integrate \(H''\) against \(y-s\) from \(s\) to infinity. The horizontal second derivative integrates to zero, so \(H(s)\le Y\int|\Delta\psi|dA\) by conformal change of variables.

## Limits

**PROVED** In \(h\le y\le2h\), proximity within \(O(h^k)\) to a bounded omitted target forces \(y|F'|=O(h^k)\) by the quarter theorem. Distortion puts the whole corresponding length-\(h\) cell at height \(h\) in one enlarged target disk. The slice estimate permits only \(O_F(1/h)\) such cells for fixed target bound and level. Their target areas sum over dyadic scales since \(2k>1\). Interior targets use continuity of the inverse on a closed subdisk. This gives no control at a prescribed omitted target and no uniform slice constant across maps.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) · No direct use seen. The two real dimensions and injective conformal area substitution pay for the entire estimate.
