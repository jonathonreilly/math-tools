---
name: Bounded sine density for binary Gaussian smoothing
does: Certify every derivative sign of the Fisher information of a two-point input at once by Laplace inversion.
use_when: A posterior variance reduces to a Gaussian transform of a shifted hyperbolic secant.
kind: bound
field: Information theory
status: proved
checked: CHECKED by Codex by differentiating the cosine transform and scaling the two atoms
source: https://hexagonmath.org/2612.08289v1 §3, spectral density proposition
found: 2026-12-26
---

## Statement

PROVED. Let \(X=m+\delta B\), \(\delta>0\), where \(P(B=1)=p\in(0,1),\ P(B=-1)=q=1-p\). Let \(J(t)\) be Fisher information for translations of the density of \(X+\sqrt t Z\) with independent standard normal \(Z\). For \(R=\sqrt{2s},\ \lambda=\frac12\log(q/p)\), define
\[
 g(s)=\frac{2\sqrt{pq}}{\pi}\int_{-R}^R
   \sin\!\left(\sqrt{R^2-u^2}\right)\operatorname{sech}(u+\lambda)\,du.
\]
Then \(|g(s)|<2\sqrt{pq}\le1\) at every finite \(s\ge0\) and \(J(t)=\int_0^\infty e^{-ts}[1-g(\delta^2s)]\,ds\) for \(t>0\). In particular all derivatives strictly alternate.

## Why it works

With \(V(\gamma)=E\operatorname{Var}(B\mid\sqrt\gamma B+Z)\), Bayes gives
\(V(\gamma)=2\sqrt{pq}\, e^{-\gamma/2}(2\pi\gamma)^{-1/2}\int e^{-u^2/(2\gamma)}\operatorname{sech}(u+\lambda)du\).
Differentiating the smoothed log density twice gives \(J(t)=1/t-\delta^2 V(\delta^2/t)/t^2\). At unit scale invert the prefactor by
\(\int_0^\infty e^{-ts}\sin\sqrt{2s}\,ds=\sqrt{\pi/2}\,t^{-3/2} e^{-1/(2t)}\).
The remaining Gaussian factor translates the Laplace variable by \(u^2/2\). The integral of the full secant weight is \(\pi\).

## Limits

CHECKED. Put \(r=\sqrt{2s}\) and differentiate \(\int_0^\infty e^{-tr^2/2}\cos(br)dr\) at \(b=1\) with a minus sign. For general scale substitute \(s\mapsto\delta^2s\) inside the density. Absolute integrability follows from the damped bounded sine and integrable secant. Adding a third atom can reverse the conclusion. A positive density here does not imply dominance over a Gaussian of matching variance.

## Tried on

- Alternating entropy derivatives (2026-12-26) — Works for binary inputs via de Bruijn’s identity. Compare [the rare-atom defect](rare-posterior.md) for the stronger inequality.
- Yang–Mills — No binary posterior description of the whole transfer spectrum identified.
