---
name: Rare-atom scaling of a Gaussian comparison defect
does: Turn derivatives of a Fisher-information deficit into derivatives of a Gaussian distribution function in a moving transition window.
use_when: A small mixture weight makes fixed-time expansions miss a change of sign.
kind: counterexample
field: Heat flow and information theory
status: proved
checked: CHECKED by Codex on the posterior identity, derivative powers and the first negative limiting value
source: https://hexagonmath.org/2612.08289v1 §4, rare atom lemma and scaling proposition
found: 2026-12-26
---

## Statement

PROVED. Let \(X=1\) with probability \(p<1/2\) and \(-1\) otherwise, \(q=1-p,\ P=4pq,\ \lambda=\tfrac12\log(q/p)\). Write \(J(t)\) for the Fisher information of \(X+\sqrt t Z\), with \(Z\) independent standard normal, and \(\Delta(t)=J(t)-1/(t+P)\). For every fixed integer \(k\ge0\) and real \(x\), set \(w=\lambda+x\sqrt\lambda\). With \(\Phi\) the standard normal CDF,
\[
 \lim_{p\downarrow0}
 \frac{(-1)^k\Delta^{(k)}(1/w)}{4p\lambda^{2+3k/2}}
 =\Phi^{(k)}(x).
\]
For each \(k\ge2\) a choice of \(x\) makes this negative. This concerns comparison with a Gaussian of equal variance.

## Why it works

With \(\Lambda(v)=(1+e^{-2v})^{-1}\), the rare atom’s mean posterior when true is \(H(w)=E\Lambda(w-\lambda+\sqrt w Z)\). The average posterior variance is \(4p(1-H)\). Differentiating the smoothed log density gives \(J=w-w^2\,4p(1-H)\), so
\[
 \Delta=4pw^2\left[H-\frac{p(1+4qw)}{1+Pw}\right].
\]
Integrate \(H\) as \(\int\Lambda'(v)\Phi((w-\lambda-v)/\sqrt w)\,dv\). Derivatives pass under the integral since the logistic density decays exponentially. After multiplying by \(\lambda^{j/2}\), only first derivatives of the CDF argument survive in \(H^{(j)}\).

## Limits

CHECKED. \(-d/dt=w^2d/dw\). The \(j\)-derivative term after \(k\) applications to \(w^2H\) is of order \(\lambda^{k+2+j/2}\), largest at \(j=k\). The rational correction is exponentially smaller. For \(k=2,\ x=1\) the limit is minus the standard normal density at one. For higher orders use the simple real zeros of Hermite polynomials. This is not uniform in \(k\). I did not replay the ball-arithmetic examples. In §3 the original two-atom \(J\) still has a positive Laplace density by a bounded sine transform.

## Tried on

- McKean’s Gaussian comparison (2026-12-26) — Worked in the source at every fixed order above two.
- Yang–Mills — A warning about uniform interpolation in rare sectors. A logistic window for a two-point prior provides no Wilson tail estimate.
