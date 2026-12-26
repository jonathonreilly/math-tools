---
name: A variational mean for three-point maxima
does: Penalize endpoint collapse while keeping reciprocal first derivatives and a free second-variation parameter.
use_when: A derivative seminorm ignores affine drift but subtracting an affine function changes the equation.
kind: bound
field: Nonlinear elliptic equations
status: proved
checked: Codex differentiated the scalar envelope and checked the endpoint power and Hessian cancellation.
source: https://arxiv.org/pdf/2612.41220v1, pp. 2–3 and 12–18, Lemmas 3.2–3.3 and 3.6
found: 2026-12-26
---

## Statement

PROVED. For \(A,B>0,\ 0<\mu<1\), define
\[
N=\max_{0<r<\min(A,B)}
(r/\mu)^\mu\left(\frac{\sqrt{(A-r)(B-r)}}{1-\mu}\right)^{1-\mu}.
\]
The maximizer is unique, smooth and equals \(\mu H\), where \(a=(A-r)/(1-\mu), b=(B-r)/(1-\mu)\) and \(H=2ab/(a+b)\). Then
\[
d\log N=\frac{dA}{2a}+\frac{dB}{2b},\qquad
N\le \frac{2^\mu}{1-\mu}A^{(1+\mu)/2}B^{(1-\mu)/2}
\]
and also the reversed bound. For \(0<\beta<\mu\), assume \([Du]_{C^{0,\beta}}\le1\) on a convex domain. Set \(z=(1-t)x+ty,\ 0<t<1,\ x\ne y,\ A=u(x)-u(z)>0,\ B=u(y)-u(z)>0\). Then
\[
\frac{N}{[t(1-t)]^{(1+\beta)/2}|y-x|^{1+\beta}}
\le C_{\mu,\beta}\min(t,1-t)^{(\mu-\beta)/2}.
\]

## Why it works

CHECKED the log objective has strictly decreasing derivative from positive to negative infinity. Stationarity gives the harmonic mean and removes the optimizer derivative. Use \(H\le2a\) and its counterpart. An interior segment minimum forces the directional derivative there to vanish. Integrate the Hölder bound to get \(A\le t|x-y|^{1+\beta}\) and the symmetric bound on \(B\).

At a maximizing triple retain \(r\) as an extra variable, since every trial objective is beneath the envelope and the optimal one touches. For \(p\)-harmonic functions at nonzero gradients, choose centered displacements at each point with covariance proportional to \(I+(p-2)\widehat{Du}\otimes\widehat{Du}\). Their expected Hessian terms vanish by the PDE. The middle displacement must equal \((1-t)\xi+t\eta+\dot t(y-x)\). The source exploits the longitudinal freedom in \(\dot t\).

## Limits

The decay estimate alone does not construct those joint displacements or ensure a noncritical maximizing triple. The paper adjusts the weight in t and uses a separate argument for smaller p. I did not check all the Appendix A inequalities.

## Tried on

- Yang–Mills (2026-12-26) ARGUED, no direct use. A second variation on gauge links would require three compatible covariances and an equation eliminating the Hessian terms. The weight by itself is group-blind.
