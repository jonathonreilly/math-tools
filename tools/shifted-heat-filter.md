---
name: A spectral window with a heat-weighted error
does: Recover localized spectral counts from integer heat traces without multiplying an approximation error by the entire dimension.
use_when: Early times are unusable but a later trace is bounded and a stretch of moments is available.
kind: decay-and-gaps
field: Constructive field theory
status: proved
checked: Tail summation, coefficient cost and trace application (Codex, by hand)
source: https://hexagonmath.org/2612.08012v1 Appendix C Lemma C.1 p. 68 and Proposition C.2 p. 69
found: 2026-12-26
---

## Statement

PROVED. Let $0<a<b$, $A\ge1$, $F$ smooth supported in $[a,b]$ and $\|F^{(k)}\|_\infty\le A^{k+1}(k!)^2$. For integers $\ell,N\ge1$ some $q(x)=\sum_{j=\ell}^{\ell+N}c_j x^j$ satisfies for $E\ge0$
$$|F(E)-q(e^{-E})|\le C^\ell e^{-c\sqrt N}e^{-\ell E},\qquad \sum |c_j|\le C^{\ell+N},$$
with $C>1,c>0$ depending only on the class. CHECKED. For a signed spectral measure $\eta$ with $\int e^{-\ell E}d|\eta|\le M$ and each indicated integer moment bounded in absolute value by $\delta$, this gives $|\int F\,d\eta|\le MC^\ell e^{-c\sqrt N}+\delta C^{\ell+N}$.

## Why it works

Approximate $x^{-\ell}F(-\log x)$, extended by zero at zero, after $x=(1+\cos\theta)/2$. The support keeps $x$ away from zero. Derivatives of $x^{-\ell}$ cost at most $k!2^{\ell+k}e^{b(\ell+k)}$ there. Leibniz and analytic composition preserve the indicated factorial-square class with an exponential prefactor in $\ell$. Integrate by parts $k\asymp\sqrt n$ times with small proportionality constant. The cosine tail is summable at the stated stretched exponential rate after reducing $c$. CHECKED. The shifted Chebyshev polynomial has alternating coefficients by its positive roots, so its coefficient norm is $|T_n(-3)|\le6^n$. Multiply back by $x^\ell$ and integrate the error against total variation.

## Limits

The moment error is amplified exponentially. A useful regime is $\ell=O(\log w)$, $N$ of order $\sqrt w$, polynomial $M$ and $\delta\le e^{-c'w}$. Fixed smooth windows omit the vacuum and may miss energies tending to zero. I did not check the paper's continuum scattering construction.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Open as a diagnostic. Use a difference of normalized transfer spectral measures for coupled boxes, with time unit a fixed physical slab. First seek a uniform later heat trace and errors smaller than $C^{-\ell-N}$ for the moments. If only a norm gap is available, arbitrary multiplicity destroys the test. A separate estimate on $(0,a)$ is necessary.
