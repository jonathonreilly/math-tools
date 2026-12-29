---
name: Canceling a growing differential by a periodic scalar gauge
does: A first-order equation and qualitative decay convert the growing factor in the plane differential into a uniformly integrable strip weight.
use_when: A section vanishes at an end at an unknown rate and a logarithmic coordinate contributes an exponential Jacobian.
kind: bound
field: Complex analysis on cylindrical ends
status: proved
checked: CHECKED by Codex for the Fourier signs, the mean mode and the cancellation at infinity.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Global-Spherical-Shells-on-Minimal-Surfaces-of-Class-VII-September-24-2026/build/sections/cylinder.tex#L395-L451 (§6, periodic gauge) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Global-Spherical-Shells-on-Minimal-Surfaces-of-Class-VII-September-24-2026/build/sections/cylinder.tex#L453-L580 (§6, exclusion of the plane)
found: 2026-12-26
---

## Statement

**PROVED.** On \(\mathbb R\times(\mathbb R/2\pi\mathbb Z)\), with \(v=t+i\theta\), let \(a\in L^1\cap L^2\). There is periodic \(g\) with \(\partial_{\bar v}g=a\) and
\[
 \sup_{j\in\mathbb Z}\|g\|_{W^{1,2}(S_j)}\le C(\|a\|_1+\|a\|_2),\qquad
 \sup_j\int_{S_j}e^{p|\operatorname{Re}g|}<\infty
\]
for every finite \(p>0\), with \(S_j=[j,j+1]\times S^1\). On a right tail where \(a\) is smooth, let \(\sigma\) be a smooth periodic scalar solving \(\partial_{\bar v}\sigma=-a\sigma\), tending uniformly to zero at infinity. Then \(e^v\sigma\) is bounded in every fixed finite strip \(L^p\) norm on a shorter tail.

## Why it works

**CHECKED.** Integrate twice the angular mean of \(a\) from \(-\infty\) to \(t\), giving modulus at most \(\|a\|_1/\pi\). On frequencies \(n\ne0\) use \(2/(i\xi-n)\) since \(i\partial_\theta e^{in\theta}=-ne^{in\theta}\). The multiplier and both first derivatives after multiplication are bounded by two. **CITED.** The two-dimensional Trudinger inequality on one rectangle gives uniform exponential square integrability after dividing by the Sobolev bound. Complete the square for either sign.

**PROVED.** The periodic holomorphic function \(e^g\sigma\) has strip \(L^2\) norms tending to zero. Interior mean values on neighbouring strips give uniform decay. It is single-valued in \(z=e^v\) and extends with a zero at infinity, hence is \(O(1/|z|)\). This cancels the \(z\) in \(dz=z\,dv\), leaving a multiple of \(e^{-\operatorname{Re}g}\).

## Limits

**CHECKED.** Without \(L^1\) the zero mode may have unbounded primitive, for example \(a(t)=1/t\) for \(t>1\), zero otherwise. Without decay take \(\sigma=1,a=0\). Constants depend on the input norms and \(p\). I did not verify the source's global choice of bundle or weighted index.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No direct use. A scalar exponential solves a commuting equation. Differentiating a matrix exponential introduces conjugated derivatives, and the periodic zero mode need not be removable.
- **ARGUED · Global spherical shell problem (2026-12-26).** The manuscript combines this with [flat-chain](flat-chain.md) to put infinitely many translates in the same weighted cohomology. The first test is simultaneous integrability of the pulled-back connection in both norms. Worked in the manuscript's plane case.
