---
name: Positive threshold mixtures by multiplicative factorization
does: Recover the unique residual scale law from positivity of a distributional derivative.
use_when: A continuum of thresholds can hide sign changes of individual densities.
kind: rigidity
field: Mathematical physics
status: proved
checked: CHECKED by Codex for the distributional normalization, beta integral and moment uniqueness
source: https://hexagonmath.org/2612.07461v1 §2, forward kernel and arcsine average, §5, mixture theorem
found: 2026-12-28
---

## Statement

PROVED. Let $0<A<\infty$, $n\ge2$ integer and $\lambda$ a finite positive measure on $(0,A]$. Set $B(x)=0$ for $x\ge1$ and for $0<x<1$ put
\[
 B(x)=4\sqrt{1-x}+2x\log\frac{1+\sqrt{1-x}}{1-\sqrt{1-x}}.
\]
On the open positive half-line set $F(r)=\int B(r/b)\,d\lambda(b)$ and $H=2(-1)^n r^{n-1} F^{(n)}/(n-1)!$ in distributions. Then $H$ is a positive measure iff
\[
 \lambda=\int_{(0,A]}\operatorname{Law}(sUT)\,d\xi(s)
\]
for a finite positive measure $\xi$, independent $U\sim\operatorname{Beta}(1/2,1/2)$ and $T\sim\operatorname{Beta}(2,n-2)$ for $n>2$, $T=1$ for $n=2$. Necessarily $\xi=H/8$.

For a finite positive mixture of $(1+bu)^{-\alpha}$, $u\ge0$, $0<b\le A$, $0<\alpha\le n$, first replace each scale by $bV$ with $V\sim\operatorname{Beta}(\alpha,n-\alpha)$ or $V=1$ at equality. This puts all shapes at order $n$ and supplies $\lambda$.

## Why it works

CHECKED. The $n$th derivative of $(1-r/s)_+^{n-1}$ is $(-1)^n(n-1)!s^{1-n}\delta_s$. Thus positivity gives the Williamson representation $F(r)=\tfrac12\int (1-r/s)_+^{n-1}dH(s)$. The difference is a polynomial vanishing above $A$. At zero the limit is $4\lambda((0,A])$, giving the mass factor eight, including a possible atom at $A$.

PROVED. Arcsine averaging of $B(x/U)$ gives $4(1-x)_+$. For $0<x<1$, the square-root term integrates to $4(1-\sqrt x)$ by $U=x+(1-x)\sin^2\theta$. For the logarithm use $\int_x^U du/\sqrt{u(u-x)}$ and interchange integrals to obtain $4(\sqrt x-x)$. CHECKED. Averaging $(1-x/T)_+$ amounts to integrating $(n-1)(n-2)(t-x)(1-t)^{n-3}$ over $[x,1]$, giving $(1-x)^{n-1}$. Finally the $r^{j-1}$ integral of $F$ gives moment $j\ge1$ of $\lambda$ times the strictly positive corresponding integral of $B$. Compact support and the mass determine $\lambda$.

## Limits

Uniqueness concerns $\xi$, not the input shape mixture. The derivative is taken before multiplication by $r^{n-1}$. Differentiating only on open intervals away from thresholds loses atoms. Positive forward data may still fail the angular test. I did not check the paper's full Euclidean to dispersive reduction.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no direct Wilson use. For a proposed scale smearing first derive its exact radial kernel and distributional order. An unmatched kernel ends this application. The auxiliary photon determinant does not identify a Yang–Mills spectral measure.
