---
name: Uniform Fourier cancellation by clipping low-degree tests
does: Make Riemann–Lebesgue decay uniform over growing polynomial spaces with only a weighted mean-square bound.
use_when: The spectral density can vanish and the number of monotonicity intervals grows sublinearly in time.
kind: bound
field: Harmonic analysis
status: proved
checked: Codex rederived the clipping tail and variation bounds, including complex tests.
source: Hexagon 2612.05921v1 [Appendix D, Lemma 2, (D4)](https://hexagonmath.org/pdf/2612.05921v1#page=22)
found: 2026-12-22
---

## Statement

PROVED. Let $I$ be a compact real interval, $\nu=w(E)dE$ a finite nonnegative absolutely continuous measure, $h\in L^2(\nu)$, and integers $n(t)\ge0$ with $n(t)=o(|t|)$. Then
$$\sup_{\deg p\le n(t),\,\|p\|_{L^2(\nu)}\le2}
\left|\int_I e^{-itE}h(E)p(E)\,d\nu(E)\right|\longrightarrow0.$$
Complex polynomials are allowed. No positive lower bound on $w$ is required.

## Why it works

CHECKED. Clip real and imaginary parts at $\pm L$. The changed set lies in $\{|p|>L\}$ of measure $\le4/L^2$, and the $L^2$ norm of the difference is at most two. Thus the integral loss is at most twice the $L^2$ norm of $h$ on that set, uniformly small by absolute continuity. Each clipped part has at most $n+1$ monotonic pieces. Total variation is at most $4L(n+1)$. Approximate $hw$ in ordinary $L^1$ by a fixed smooth function at cost multiplied by $\sqrt2 L$, then integrate by parts. The remaining bound is $O_{L,g}((n+1)/|t|)$. Choose $L$, then the approximation $g$, then time.

## Limits

A single spectral atom breaks decay. This gives no quantitative rate for arbitrary $h,w$. I did not check the passage from continuum spatial supports to the required spectral test degree.

## Tried on

- **Yang–Mills (2026-12-22)** ARGUED, no use for threshold exclusion. Continuous spectral weight reaching zero can satisfy the conclusion without any mass gap.
