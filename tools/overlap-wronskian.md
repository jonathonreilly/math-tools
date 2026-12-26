---
name: A measure-valued Wronskian for overlap equations
does: An almost-everywhere contact equation identifies a continuous response across atoms and gaps and forces a support cutoff.
use_when: Two Lipschitz potentials have curvature measures proportional on an unknown support.
kind: rigidity
field: Spherical spin glasses
status: proved
checked: CHECKED by Codex — derived the Wronskian including jump terms and checked a single-atom solution. The passage from finite Gibbs identities to the contact equation is not verified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-free-energy-of-the-spherical-random-perceptron-September-24-2026/build/paper.tex#L1256-L1357 §6, spherical self-consistency | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-free-energy-of-the-spherical-random-perceptron-September-24-2026/build/paper.tex#L213-L228 §2, definition of D
found: 2026-12-22
---

## Statement

**PROVED.** Let \(\mu\) be a probability on \([0,1]\), \(0\le a\le K<\infty\) measurable. Define
\[
 D(t)=1-t-\int(s-t)_+\,d\mu(s),\qquad
 U(t)=t\left[1+\int(1-s)a(s)\,d\mu(s)\right]-\int(t-s)_+a(s)\,d\mu(s).
\]
If \(U=aD\) \(\mu\)-almost everywhere, then \(D(t)>0\) for \(t<1\),
\[
 U(t)/D(t)=\int_0^t D(x)^{-2}\,dx,\qquad
 \sup\operatorname{supp}\mu\le K/(1+K).
\]
The ratio is a continuous representative of the response on the support.

## Why it works

**PROVED.** In the spherical model integration of the tangent field \(x^2-R_{12}x^1\) removes the radial derivative. Gaussian integration by parts leaves a three-replica term. The conditional overlap mixture and ultrametricity reduce it to the displayed contact equation once the gradient covariance is a function of overlap.

**CHECKED.** Since \(U(1)=1,D(1)=0\), bounded contact excludes a neighborhood of 1. Now \(D(t)=\int(1-\max(s,t))\,d\mu(s)>0\) for \(t<1\). In the open interval, \(D''=-\mu,\ U''=-a\mu\) as measures. Thus \(d(U'D-UD')=(U-aD)\mu=0\), including the jump at every interior atom. Above the support \(D=1-t\) and \(U\) is affine, giving Wronskian 1. Integrate the quotient derivative from zero. Since \(D(t)\le1-t\), \(a(r)\ge r/(1-r)\) almost everywhere on the support. For a single atom at \(r<1\), \(D=1-r\) below it and the equation indeed requires \(a(r)=r/(1-r)^2\).

## Limits

**CHECKED.** The endpoint value fixes the constant. The identity needs exact contact as a measure. An approximate version loses inverse powers of \(D\) near 1.

## Tried on

- **ARGUED · SU(2) (2026-12-22), no direct use.** An eigenvalue measure alone gives no second potential with curvature \(-a\mu\) and the stated contact equation. Assuming bounded response near the top of the transfer spectrum would risk assuming the desired exclusion.
