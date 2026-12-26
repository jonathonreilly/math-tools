---
name: Cauchy interpolation for a confluent Pfaffian lower bound
does: Obtain a logarithmic determinant gain uniformly in the multiplicities of two site types.
use_when: A skew kernel has a positive exponential alternant but its reference matrix becomes singular at repeated nodes.
kind: bound
field: Integrable probability
status: proved
checked: Codex checked the rank-one addition, Cauchy error, transition width and integral coefficient. The full lattice normalization was not checked.
source: 237.07 denominator bound https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Marked-polygon-correlations-and-one-arc-bounds-September-26-2026/build/sections/03_denominator.tex#L1-L244 · 237.12 shifted Pfaffian comparison https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-marked-polygon-estimates-and-sharp-finite-bridge-moments-September-26-2026/build/sections/magnetic.tex#L867-L949
found: 2026-12-22
---

## Statement

**PROVED** In 237.07 take \(\beta=\pi/4,\ \gamma=4/3,\ d=\cos\beta\),
\(f(u)=\sinh(u)/(\cosh(u)+d)\), \(f_0(u)=\tanh(\gamma u/2)\).
For even \(N\), \(a_j=i y_j,\ y_j\in\{0,\beta\}\), write \(f[a]_{ij}=f(a_i-a_j)\), and take the ratio at repeated nodes by canceling the common alternating Vandermonde before taking limits. Uniformly in both multiplicities,
\[
 \log\left|(\gamma/2)^{-N}
   \left(\frac{\mathrm{Pf}\, f[a]}{\mathrm{Pf}\, f_0[a]}\right)^2\right|
 \ge(5/24-o(1))\log N.
\]
237.12 gets a bounded additive error in its shifted normalization by a separate double-residue argument.

## Why it works

**PROVED** First center and separate the nodes in \([-\beta/2,\beta/2]\) in height. The odd Fourier measure of \(f_0\) on \(k>0\) is \(dk/(i\gamma\sinh(3\beta k))\) multiplying \(e^{iku}-e^{-iku}\). For \(f\) multiply it by \((\gamma/2)e^{S(k)}\) where \(S=\log(1+1/(2\cosh(2\beta k)))\). Expand in pairs of exponential columns. Ordered real exponentials form a fixed-sign determinant by Rolle induction. Jensen reduces the logarithm to the derivative of the squared reference Pfaffian with measure tilted by \(1+tS\).

**CHECKED** Adding \((1+tS(0))\mathbf1\mathbf1^T\) leaves the even skew determinant unchanged by skewness of the inverse, then continuity. Conjugating entries by \(e^{-\gamma u/2}\) turns \(1+f_0\) into \(K(u)=\mathrm{sech}(\gamma u/2)\). With \(B(z)=\prod_i\tanh(\gamma(z-a_i)/2)\), the bordered Cauchy determinant gives
\(K[z,a]K[a]^{-1}K[a,w]=K(z-w)(1-B(z)B(w))\).
On lines \(\Im z=\pm h,\ \beta/2<h<\beta\), all factors have modulus at most one and \(|B|\le e^{-cN e^{-\gamma|\Re z|}}\). Outside \(|\Re z|\le\log N/\gamma\), telescoping bounds \(|1-B|\le CN e^{-\gamma|\Re z|}\) at both ends by even parity.

**PROVED** In Fourier convention \(\widehat K=\int e^{-ikx}K(x)\,dx\), the derivative kernel has multiplier \(\widehat K T\), \(T(k)=S(k-i\gamma/2)\). Integrate the bordered kernel at \(z=x+r/2\pm ih,w=x-r/2\mp ih\) against \(g(r)\,dr\,dx\) and sum signs, where \(\widehat g(-k)=T(k)/(2\widehat K(k)\cosh(2hk))\). This computes the log derivative with effective width \(2\log N/\gamma\). **CHECKED** For \(y=e^{-2\beta k}\), \(k>0\), \(e^S=(1-y^3)/[(1-y)(1+y^2)]\). Integrating the three logs gives \(\int S=5\pi^2/(72\beta)\), hence the factor \(5/24\) after multiplying by the width and dividing by \(2\pi\).

## Limits

The inverse is used only before confluence. The wedge of real exponential columns is what permits Jensen. Arbitrary complex nodes can destroy that sign. An exponent comparison alone offers no bounded factor.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. A Wilson character expansion would first need a fixed-sign paired alternant with a solvable reference kernel. No such reduction is supplied.
