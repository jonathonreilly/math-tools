---
name: Exact smoothing of a periodic branch and charge accounting
does: Unwrap a cosine into a Gaussian with a small analytic correction and pay repeated charged steps without counting charges twice.
use_when: A hard branch cut spoils derivatives and a small charged block may carry a large dipole.
kind: multiscale
field: Planar rotor models
status: proved
checked: CHECKED periodization, real Hessian, alternative estimates and telescoping by hand. The full history norm was not checked.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/BKT-universality-for-height-and-planar-spin-fields-September-24-2026/paper.pdf §§6.1, 6.6 and 7.2, branch factor, charge budget and diagnostic Hessian
found: 2026-12-22
---

## Statement

**PROVED.** Fix sufficiently small \(\nu>0\), \(b\) sufficiently large. Convolve the indicator of \([-\pi\sqrt b,\pi\sqrt b]\) with the real centered Gaussian density of variance \(\nu^2\), calling the entire extension \(h_b\). Let \(f_b(z)=h_b(z)\exp(z^2/2+b(\cos(z/\sqrt b)-1))\). For real \(x,y\), \(P=2\pi\sqrt b\),
\[
 \sum_{m\in\mathbb Z}e^{-(x+mP)^2/2} f_b(x+mP)=e^{b(\cos(x/\sqrt b)-1)},\quad
 |f_b(x+iy)-1|\le C b^{-1}e^{\kappa x^2+C y^2 e^{|y|/\sqrt b}},\quad
 (\log f_b)''(x)\ge-\nu^{-2}
\]
for some \(\kappa<1/2,C<\infty\) independent of \(b\).

For the subsequent integration use this **CHECKED** scalar form of the charge estimate. At a node with real charge array \(k\), \(q=|\sum k|>0\), shell covariance \(\Gamma\ge0\), anchor \(v\), \(d=\Gamma_{vv}\ge c\log L\), suppose
\[
 |(k,\Gamma e_v)-d\sum k|\le C_1 H,\quad H_{\rm out}\le q+H/2,\quad H\ge0.
\]
For \(C_1>0\) put \(\epsilon=c/(2C_1)\) and require \(\log L\ge4/\epsilon\). Then either \((k,\Gamma k)\ge q^2d/4\) or \(H-H_{\rm out}\ge\epsilon q\log L/4\). For \(C_1=0\) the first holds.

## Why it works

**CHECKED.** Translated intervals partition the line, even after convolution. On the real line \((\log h_b)''=-\nu^{-2}+\nu^{-4}\operatorname{Var}_x(t)\) under the truncated Gaussian. The other term contributes \(1-\cos(x/\sqrt b)\). Quadratic decay of \(1-\cos\) in the central branch and Gaussian cutoff tails outside a slightly larger interval leave a strict margin below \(1/2\). For \(|x|\le\sqrt b\) the cancellation of the quadratic gives a Taylor cost \(O(b^{-1}|z|^4e^{|y|/\sqrt b})\), absorbed in the spare Gaussian and imaginary allowances. Outside, spend part of the margin to gain \(1/b\).

For \(H\le\epsilon q\log L\), use Cauchy–Schwarz in the shell covariance against \(e_v\). Otherwise subtract the outgoing bound and use \(q<H/4\). If at every merger the output budget is at most the sum of child budgets, summing losses over the tree costs at most the initial leaf budget. The source only attenuates **neutral** branches in Taylor steps. Nonzero node totals stay in \(P\mathbb Z\) even when individual entries cease to be integral. This makes either payment effective. The real Hessian bound also controls a variance in a positive auxiliary law used to keep the tuning parameters admissible.

## Limits

One must verify the anchor and budget inequalities in the actual smooth test norm and keep independently completed coefficients separate from live integrations. The analytic bound permits an imaginary cost growing faster than Gaussian. A real-only estimate cannot replace it.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** On a maximal torus the periodization is exact. Before using it on SU(2), include the radial Haar factor \(\sin^2\theta\). Its log Hessian diverges negatively at the endpoints, defeating a literal global lower bound with the Jacobian absorbed. Keeping Haar separate would still require noncommutative transport and a quantized surviving sector. The scalar smoothing alone also works for U(1).
