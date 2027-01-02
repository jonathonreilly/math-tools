---
name: A Fourier sign test for predictive widening
does: Detects a strict local gain in population energy score when Gaussian predictive covariance is increased.
use_when: The predictive and target share a Gaussian observation noise floor and residual variability is uncertain.
kind: comparison
field: Bayesian inference
status: proved
checked: Codex checked the derivative factor, integrability and strict sign including singular perturbations
source: https://arxiv.org/pdf/2612.36915v1 Appendix D, Lemma D.1 and Proposition D.1, (D.2), pp. 23–25
found: 2026-12-28
---

## Statement

PROVED. Let \(Y=X+Z\) in \(\mathbb R^d\), \(\mathbb E|X|<\infty\), \(Z\sim N(0,\sigma^2I)\) independent, \(\sigma>0\). Let \(U,U'\) be independent draws, also independent of \(Y\), from \(N(m,\sigma^2I+A+tD)\), \(A,D\succeq0,\ D\ne0,\ |t|<\sigma^2/(2\|D\|)\). Put \(R(t)=\mathbb E|U-Y|-\tfrac12\mathbb E|U-U'|\),
\(B(\xi)=e^{-\xi^TA\xi/2}-\mathbb E\cos(\xi\cdot(X-m))\), \(c_d=\pi^{(d+1)/2}/\Gamma((d+1)/2)\). Then
\[
 R'(0)=-\frac1{2c_d}\int\frac{\xi^TD\xi}{|\xi|^{d+1}}
 e^{-\sigma^2|\xi|^2-\xi^TA\xi/2} B(\xi)\,d\xi.
\]
Nonnegative \(B\) positive on a set of positive measure gives strict improvement for small positive \(t\). When \(A=0\) this holds unless \(X=m\) almost surely.

## Why it works

CITED Fourier representation of energy distance. The score excess over the true law is half that distance. CHECKED. Differentiating its squared transform difference gives twice a real part, while the Gaussian derivative supplies \(-\xi^TD\xi/2\). A constant times \(|\xi|^{1-d}e^{-\sigma^2|\xi|^2/2}\) dominates. The kernel of nonzero \(D\) is null. For \(A=0\), equality requires the expected cosine to be one everywhere by continuity, forcing the point mass.

## Limits

This is a sufficient local population test. It need not follow a nonlinear posterior path and says nothing by itself about calibration, sample reuse or global temperature choice. I did not check adaptive SMC convergence.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. No direct use. Widening a predictive covariance optimizes a scoring rule. It provides no upper bound on excited spectral weight.
