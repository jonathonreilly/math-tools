---
name: Moving an identity anchor to infinity
does: Bounds the negative part and curvature of a subharmonic limit using only upper estimates and a differently normalized approximant at each distance.
use_when: A determinant has no known nonzero value, but subtracting an operator value at a distant point costs a decaying constant.
kind: bound
field: Potential theory and operator determinants
status: proved
checked: CHECKED by hand here, including the boundary weight, integrated constant, reverse Fatou and curvature cutoff. No verification of the companion determinant theory.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/The-strong-Birch-and-Swinnerton-Dyer-conjecture-for-elliptic-curves-over-Q-December-25-2026/build/main.tex#L2173-L2244 (§3, curvature and disk cokernels)
found: 2026-12-27
---

## Statement

**PROVED, analytic core.** On \(\Re t>0\) let \(u\) be subharmonic, initially allowing the identically negative infinite function. For all sufficiently large integers \(R\) let \(u_R\) be subharmonic with \(u_R(R)=0\). Assume
\[
 u_R(t)\le C(|1+t|^{-4}+R^{-4}),\qquad
 \limsup_R u_R(t)\le u(t)\le C|1+t|^{-4}.
\]
Then for each \(\sigma>0\)
\[
 0\le\int_{\mathbb R}u(\sigma+iy)\,dy,\qquad
 \int_{\mathbb R}|u(\sigma+iy)|\,dy\le\pi C(1+\sigma)^{-3}.
\]
In particular \(\nu=\Delta u/(2\pi)\) is defined and
\(\nu(\Re t\ge a)\ll C/[a^2(1+a)^2]\) for all \(a>0\), with an absolute constant.

## Why it works

**CHECKED.** Apply the disk submean inequality at \(R\) after mapping \(\Re t>\sigma\) to the disk. The upper bound permits passage to the boundary by reverse Fatou. After dropping the positive normalization the boundary weight is \(w_R(y)=(1+y^2/(R-\sigma)^2)^{-1}\). Thus \(\int w_R u_R\ge0\). Subtract \(C R^{-4}\) before taking limits. Its integral costs only \(\pi C(R-\sigma)R^{-4}\). The remaining weighted functions have a common integrable majorant \(C|1+\sigma+iy|^{-4}\). Reverse Fatou gives the first assertion. Twice the integral of that majorant gives the second. Integrate from \(a/2\) rightwards and test the curvature against smooth cutoffs equal to one on \(\{\Re t\ge a, |t|\le R\}\) supported in \(\{\Re t\ge a/2,|t|\le2R\}\). Their Laplacians are \(O(a^{-2})\) for \(R\ge a\). Move the derivatives onto the cutoff and exhaust.

**PROVED / CITED.** For the paper's \(Q(t)=I-T(t)\) choose \(Q_R(t)=I-T(t)+T(R)\). Only the constant Taylor coefficient changes and \(Q_R(R)=I\). *Cohomology II* [III], §§58 and 60 supplies upper semicontinuity, subharmonicity, nuclear estimates and the separate interpretation as disk cokernel length. The analytic inequality alone implies no cohomological injectivity.

## Limits

**CHECKED.** A constant error of size \(1/R\) has order-one integrated cost. Subtracting \(u(R)\) would already require a finite value and control of its negative part. Differences of subharmonic functions need not be subharmonic. An ordinary heat trace with discrete spectrum need not decay on vertical lines.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), worth testing.** Seek a relative determinant for the two boxes with fixed-cutoff normalization by subtracting the distant operator before taking a logarithm. First check the sign of its disk masses. A zero of \(Z_{2D}\) unmatched by sixteen times the multiplicity in \(Z_D\) gives negative mass in the log ratio and kills this direct approach. For a separate positive determinant test vertical integrability and the \(R\)-dependence of the additive error before taking any cutoff limit. Open.
- **ARGUED · Fredholm resonances (2026-12-27), untested.** In a zero-counting problem with norm decay for a holomorphic perturbation, examine whether the shifted operator stays in the same determinant class with a common vertical majorant.
