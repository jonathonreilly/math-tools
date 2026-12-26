---
name: Energy stopping on the candidate path
does: A stopped change of measure gives weak uniqueness for a path-dependent drift with energy controlled only under candidate solutions.
use_when: An extended energy integral on the reference law may fail to attain its first level.
kind: comparison
field: Stochastic differential equations
status: proved
checked: Codex, checked the transferred stopping time and the sign and scaling of the inverse density
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Thermal-FK-Ising-interfaces-and-massive-SLE-October-5-2026/paper.pdf §6 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Thermal-FK-Ising-interfaces-and-massive-SLE-October-5-2026/build/sections/uniqueness.tex#L55
found: 2026-12-22
---

## Statement

**PROVED** with **CITED** bounded-energy Girsanov. Fix \(\kappa>0\) and a single progressively measurable nonanticipating real functional \(b(t,x)\) on continuous paths starting at zero. There is at most one law of a continuous weak solution
\(dX_t=\sqrt\kappa\,dB_t+b(t,X)dt,\ X_0=0\)
satisfying \(\int_0^T b(s,X)^2ds<\infty\) almost surely for each finite \(T\). Use the usual right-continuous augmentation. No unstopped exponential moment under Wiener measure is assumed.

## Why it works

**CHECKED.** Write \(A_t(x)=\int_0^t b^2,\ \sigma_n(x)=\inf\{t:A_t(x)\ge n\}\wedge T\). Under a candidate, stop at \(\tau=\sigma_n(X)\). Tilt by the exponential of \(-\int_0^\tau b\,dB/\sqrt\kappa-A_\tau/(2\kappa)\). Under this equivalent law \(Y=\sqrt\kappa B+\int_0^{\cdot\wedge\tau} b\,ds\) is a full scaled Wiener path agreeing with \(X\) through \(\tau\). If \(\tau<T\), energy equals \(n\) there by candidate continuity, so \(\sigma_n(Y)=\tau\) even if energy becomes infinite immediately afterwards. If \(\tau=T\) agreement is global. Thus the stopped Wiener integral is defined in \(L^2\), with one canonical version. Weight its stopped path by
\[
 \exp\left\{\kappa^{-1}\int_0^{\sigma_n} b(s,Y)dY_s-A_{\sigma_n}(Y)/(2\kappa)\right\}.
\]
Substitution of \(dY=\sqrt\kappa\,dB+b\,dt\) before stopping verifies the inverse. Every candidate has this same stopped law. Remove stopping by bounded convergence under each candidate.

## Limits

This supplies neither existence nor pathwise uniqueness. Stopping times use right continuity since the energy is extended valued. The argument would fail with a solution-dependent choice of drift on exceptional paths. I did not verify the earlier field-to-functional construction.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), no direct use.** Uniqueness of a driven law does not bound its spectral gap. A stochastic-quantization transfer would first need a common path functional and finite energy through cutoff removal.
